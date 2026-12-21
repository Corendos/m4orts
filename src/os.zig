const std = @import("std");

const microzig = @import("microzig");

const max_tasks = 16;

var tasks: [max_tasks]Task = undefined;
var task_count: usize = 0;
var current_task_index: ?usize = null;
var ready_priorities: std.bit_set.Static(32) = .empty;
var ready_queues: [32]std.DoublyLinkedList = @splat(.{});

var stacks: [max_tasks][256]u32 align(8) = undefined;

var idle_task: Task = undefined;
var idle_stack: [64]u32 align(8) = undefined;

const initial_xpsr: u32 = 0x01000000;

pub const Task = struct {
    sp: [*]u32,
    state: State,
    priority: u5 = 0,
    base_priority: u5 = 0,

    owned_mutex: std.SinglyLinkedList = .{},
    ready_node: std.DoublyLinkedList.Node = .{},

    pub const State = union(enum) {
        ready,
        running,
        sleeping: u32,
        blocked: ?u32,
    };

    pub fn spawn(entry: TaskEntry, priority: u5) void {
        if (task_count >= max_tasks) @panic("Too many tasks");
        tasks[task_count] = .init(entry, &stacks[task_count], priority);
        pushReady(&tasks[task_count]);
        task_count += 1;
    }

    pub fn init(entry: TaskEntry, stack: []align(8) u32, priority: u5) Task {
        const stack_start = @intFromPtr(stack.ptr);
        const stack_end = stack_start + stack.len * @sizeOf(u32);

        var sp = stack_end;
        sp = std.mem.alignBackward(usize, sp, 8);

        if (sp < stack_start or sp - stack_start < @sizeOf(Context)) {
            @panic("Insufficient stack size");
        }
        sp -= @sizeOf(Context);

        const context: *Context = @ptrFromInt(sp);
        context.* = .{
            .software = .{
                .r4 = 0,
                .r5 = 0,
                .r6 = 0,
                .r7 = 0,
                .r8 = 0,
                .r9 = 0,
                .r10 = 0,
                .r11 = 0,
                .lr = 0xffff_fffd,
            },
            .hardware = .{
                .r0 = 0, // Task argument
                .r1 = 0,
                .r2 = 0,
                .r3 = 0,
                .r12 = 0,
                .lr = 0,
                .pc = @intFromPtr(entry) & ~@as(u32, 1),
                .xpsr = initial_xpsr,
            },
        };

        return .{
            .sp = @ptrFromInt(sp),
            .state = .ready,
            .priority = priority,
            .base_priority = priority,
        };
    }

    // Returns the highest priority amongst all the waiters of all the mutexes
    // owned by this task, or null if there is none.
    fn effectivePriority(self: *const Task) u5 {
        var max_priority: u5 = self.base_priority;

        var current: ?*std.SinglyLinkedList.Node = self.owned_mutex.first;
        while (current != null) {
            const current_mutex: *const Mutex = @fieldParentPtr("owned_node", current.?);
            if (current_mutex.highestWaitingPriority()) |priority| {
                max_priority = @max(max_priority, priority);
            }
            current = current.?.next;
        }

        return max_priority;
    }
};

fn taskIndexFromTaskPtr(task: *const Task) usize {
    const index = @as([*]const Task, @ptrCast(task)) - @as([*]const Task, @ptrCast(&tasks));
    std.debug.assert(index < task_count);

    return index;
}

comptime {
    if (@sizeOf(Context) != 68) {
        @compileError("Invalid context size");
    }

    if (@alignOf(Context) != @alignOf(u32)) {
        @compileError("Invalid context alignment");
    }
}

const Context = extern struct {
    software: SoftwareFrame,
    hardware: HardwareFrame,

    pub const SoftwareFrame = extern struct {
        r4: u32,
        r5: u32,
        r6: u32,
        r7: u32,
        r8: u32,
        r9: u32,
        r10: u32,
        r11: u32,
        lr: u32,
    };
    pub const HardwareFrame = extern struct {
        r0: u32,
        r1: u32,
        r2: u32,
        r3: u32,
        r12: u32,
        lr: u32,
        pc: u32,
        xpsr: u32,
    };
};

const TaskEntry = *const fn () noreturn;

fn addTask(task: Task) void {
    if (task_count >= max_tasks) @panic("Too many tasks");
    tasks[task_count] = task;
    task_count += 1;
}

export fn schedule(current_sp: [*]u32) [*]u32 {
    const prev = enterCritical();
    defer exitCritical(prev);

    if (current_task_index) |ct| {
        const task = &tasks[ct];
        task.sp = current_sp;
        if (task.state == .running) {
            makeReady(task);
        }
    } else {
        idle_task.sp = current_sp;
        idle_task.state = .ready;
    }

    const next_task = popHighestReady();

    if (next_task) |nt| {
        current_task_index = taskIndexFromTaskPtr(nt);
        nt.state = .running;
        return nt.sp;
    } else {
        current_task_index = null;
        idle_task.state = .running;
        return idle_task.sp;
    }
}

pub fn init() void {
    idle_task = .init(idleTask, &idle_stack, 0);
}

pub fn start() noreturn {
    if (task_count == 0) @panic("No task");
    microzig.chip.peripherals.SystemControl.SHPR3.modify_one("PRI_14", 0xFF);
    microzig.chip.peripherals.SystemControl.SHPR3.modify_one("PRI_15", 0xFF);

    const maybe_task = popHighestReady();

    const sp = if (maybe_task) |task| b: {
        task.state = .running;
        current_task_index = taskIndexFromTaskPtr(task);
        break :b task.sp;
    } else b: {
        idle_task.state = .running;
        break :b idle_task.sp;
    };

    initSysTick(48000);
    asm volatile ("svc #0"
        :
        : [sp] "{r0}" (sp),
        : .{ .memory = true });
    unreachable;
}

pub fn svcCallHandler() callconv(.naked) void {
    asm volatile (
        \\ldr r1, =0xE000ED08
        \\ldr r1, [r1]
        \\ldr r1, [r1]
        \\ldmia r0!, {r4-r11,lr}
        \\msr psp, r0
        \\msr msp, r1
        \\bx lr
    );
}

pub fn pendSvHandler() callconv(.naked) void {
    asm volatile (
        \\mrs r0, psp
        \\tst lr, #0x10
        \\it eq
        \\vstmdbeq r0!, {s16-s31}
        \\stmdb r0!, {r4-r11,lr}
        \\bl schedule
        \\ldmia r0!, {r4-r11,lr}
        \\tst lr, #0x10
        \\it eq
        \\vldmiaeq r0!, {s16-s31}
        \\msr psp, r0
        \\bx lr
    );
}

pub fn sysTickHandler() callconv(.c) void {
    const prev = enterCritical();
    defer exitCritical(prev);

    for (tasks[0..task_count]) |*task| {
        switch (task.state) {
            .sleeping => |*countdown| {
                countdown.* -= 1;
                if (countdown.* == 0) {
                    makeReady(task);
                }
            },
            .blocked => |*maybe_countdown| {
                if (maybe_countdown.*) |*countdown| {
                    countdown.* -= 1;
                    if (countdown.* == 0) {
                        makeReady(task);
                    }
                }
            },
            else => {},
        }
    }
    yield();
}

fn initSysTick(cycles: u32) void {
    if (cycles < 2 or cycles > std.math.maxInt(u24)) @panic("Too many cycles requested");
    microzig.chip.peripherals.SysTick.RVR.write_raw(cycles - 1);
    microzig.chip.peripherals.SysTick.CVR.write_raw(0);
    microzig.chip.peripherals.SysTick.CSR.write(.{
        .ENABLE = .VALUE_1,
        .TICKINT = .VALUE_1,
        .CLKSOURCE = .VALUE_1,
        .COUNTFLAG = 0,
    });
}

export fn yield() void {
    microzig.chip.peripherals.SystemControl.ICSR.write_raw(1 << 28);
}

fn idleTask() noreturn {
    while (true) {
        asm volatile ("wfi");
    }
}

const kernel_basepri: u32 = 4 << 5;

pub fn enterCritical() u32 {
    return asm volatile (
        \\mrs %[ret], basepri
        \\msr basepri_max, %[pri]
        : [ret] "=&r" (-> u32),
        : [pri] "r" (kernel_basepri),
        : .{ .memory = true });
}

pub fn exitCritical(prev: u32) void {
    asm volatile ("msr basepri, %[prev]"
        :
        : [prev] "r" (prev),
        : .{ .memory = true });
}

pub fn sleep(ticks: u32) void {
    if (ticks == 0) return;
    const prev = enterCritical();
    defer exitCritical(prev);
    tasks[current_task_index.?].state = .{ .sleeping = ticks };
    yield();
}

pub const Mutex = struct {
    owner_index: ?usize = null,
    waiting: std.bit_set.Static(max_tasks) = .empty,

    owned_node: std.SinglyLinkedList.Node = .{},

    pub fn lock(self: *Mutex) void {
        const prev = enterCritical();
        defer exitCritical(prev);

        const cti = current_task_index orelse @panic("Mutex used outside of a task");
        if (self.owner_index != null and self.owner_index.? == cti) @panic("Mutex already owned");

        if (self.owner_index == null) {
            // If nobody is currently owning the mutex, we take ownership
            self.owner_index = cti;

            // Add this mutex to the list of owned mutex of the task
            // We add it at the beginning as it's simpler
            tasks[cti].owned_mutex.prepend(&self.owned_node);
        } else {
            // If someone is currently owning the mutex, we put ourselves in the waitlist
            // and mark ourselves blocked
            self.waiting.set(cti);
            tasks[cti].state = .{ .blocked = null };

            // If the task currently owning the mutex has a lower priority, temporarily boost
            // its priority to avoid priority inversion.
            const owner_task = &tasks[self.owner_index.?];
            if (owner_task.priority < tasks[cti].priority) {
                if (owner_task.state == .ready) {
                    removeReady(owner_task);
                }
                owner_task.priority = tasks[cti].priority;
                if (owner_task.state == .ready) {
                    pushReady(owner_task);
                }
            }

            // Yield because we are blocked
            yield();
        }
    }

    pub fn unlock(self: *Mutex) void {
        const prev = enterCritical();
        defer exitCritical(prev);

        const cti = current_task_index orelse @panic("Mutex used outside of a task");
        if (self.owner_index == null or self.owner_index.? != cti) @panic("Mutex not owned");
        const current_task = &tasks[cti];

        // We remove this mutex from the list of owned mutex
        current_task.owned_mutex.remove(&self.owned_node);

        if (popHighestPriorityWaiter(&self.waiting)) |next_index| {
            const next_task = &tasks[next_index];

            // Make the next task owner of the mutex so that when it's rescheduled again
            // it has ownership
            self.owner_index = next_index;
            makeReady(next_task);

            // Add this mutex to the list of owned mutex of the task
            // We add it at the beginning as it's simpler
            next_task.owned_mutex.prepend(&self.owned_node);

            // Recompute the new task priority from currently owned mutexes or restore the base priority
            current_task.priority = current_task.effectivePriority();

            // If the task we want to wake up has a higher priority, give it a chance to be scheduled
            if (next_task.priority > current_task.priority) {
                yield();
            }
        } else {
            // If nobody was waiting for the mutex, we simply set no owner.
            self.owner_index = null;
        }
    }

    fn highestWaitingPriority(self: *const Mutex) ?u5 {
        var priority: ?u5 = null;
        var it = self.waiting.iterator(.{});
        while (it.next()) |index| {
            if (priority == null or priority.? < tasks[index].priority) {
                priority = tasks[index].priority;
            }
        }
        return priority;
    }
};

pub const Semaphore = struct {
    count: usize,
    waiting: std.bit_set.Static(max_tasks) = .empty,

    pub fn wait(self: *Semaphore) void {
        const prev = enterCritical();
        defer exitCritical(prev);

        if (self.count > 0) {
            self.count -= 1;
            return;
        } else {
            self.waiting.set(current_task_index.?);
            tasks[current_task_index.?].state = .{ .blocked = null };
            yield();
        }
    }

    pub fn waitTimeout(self: *Semaphore, timeout: u32) bool {
        if (timeout == 0) return self.tryWait();
        const prev = enterCritical();

        if (self.count > 0) {
            defer exitCritical(prev);
            self.count -= 1;
            return true;
        } else {
            self.waiting.set(current_task_index.?);
            tasks[current_task_index.?].state = .{ .blocked = timeout };
            yield();
            // This is required so that we can actually yield
            exitCritical(prev);

            // We need to reacquire the critical section here
            const prev2 = enterCritical();
            defer exitCritical(prev2);
            const success = if (self.waiting.isSet(current_task_index.?)) b: {
                // If we are still waiting when we wake, it means we timed out
                // We clear ourselves from waiting
                self.waiting.unset(current_task_index.?);
                break :b false;
            } else true;

            return success;
        }
    }

    pub fn tryWait(self: *Semaphore) bool {
        const prev = enterCritical();
        defer exitCritical(prev);

        if (self.count > 0) {
            self.count -= 1;
            return true;
        } else {
            return false;
        }
    }

    pub fn signal(self: *Semaphore) void {
        const prev = enterCritical();
        defer exitCritical(prev);

        if (popHighestPriorityWaiter(&self.waiting)) |next| {
            makeReady(&tasks[next]);
            if (current_task_index == null or tasks[next].priority > tasks[current_task_index.?].priority) {
                yield();
            }
        } else {
            self.count += 1;
        }
    }
};

pub fn Queue(comptime T: type, comptime capacity: usize) type {
    if (capacity == 0) @compileError("Queue requires a capacity > 0");
    return struct {
        buffer: [capacity]T,
        read_index: usize,
        write_index: usize,
        read_semaphore: Semaphore,
        write_semaphore: Semaphore,

        pub const empty: @This() = .{
            .buffer = undefined,
            .read_index = 0,
            .write_index = 0,
            .read_semaphore = .{ .count = 0 },
            .write_semaphore = .{ .count = capacity },
        };

        pub fn send(self: *@This(), item: T) void {
            self.write_semaphore.wait();
            const prev = enterCritical();
            self.buffer[self.write_index] = item;
            self.write_index = (self.write_index + 1) % capacity;
            exitCritical(prev);
            self.read_semaphore.signal();
        }

        pub fn trySend(self: *@This(), item: T) bool {
            if (!self.write_semaphore.tryWait()) return false;
            const prev = enterCritical();
            self.buffer[self.write_index] = item;
            self.write_index = (self.write_index + 1) % capacity;
            exitCritical(prev);
            self.read_semaphore.signal();
            return true;
        }

        pub fn receive(self: *@This()) T {
            self.read_semaphore.wait();
            const prev = enterCritical();
            const result = self.buffer[self.read_index];
            self.read_index = (self.read_index + 1) % capacity;
            exitCritical(prev);
            self.write_semaphore.signal();
            return result;
        }
    };
}

fn popHighestPriorityWaiter(waiting: *std.bit_set.Static(max_tasks)) ?usize {
    var index: ?usize = null;
    var priority: ?u8 = null;
    var it = waiting.iterator(.{});
    while (it.next()) |candidate_index| {
        const candidate = tasks[candidate_index];
        if (priority == null or priority.? < candidate.priority) {
            index = candidate_index;
            priority = candidate.priority;
        }
    }

    if (index) |i| {
        waiting.unset(i);
    }

    return index;
}

pub fn pushReady(task: *Task) void {
    // We push the task to the end of the list so that order is round-robin
    ready_queues[task.priority].append(&task.ready_node);
    // We set the flag unconditionally because in both cases after the previous line we have a ready
    // task of given priority.
    ready_priorities.set(task.priority);
}

pub fn removeReady(task: *Task) void {
    // We remove the task from the list
    ready_queues[task.priority].remove(&task.ready_node);
    // If the list is empty, we clear the ready flag for this priority
    if (ready_queues[task.priority].first == null) {
        ready_priorities.unset(task.priority);
    }
}

pub fn popHighestReady() ?*Task {
    const highest_ready_index = ready_priorities.findLastSet() orelse return null;

    // We could directly call `popFirst` but I prefer to get it and call `removeReady` so that ready
    // flag is updated.
    const task: *Task = @fieldParentPtr("ready_node", ready_queues[highest_ready_index].first.?);
    removeReady(task);

    return task;
}

pub fn makeReady(task: *Task) void {
    if (task.state != .ready) {
        pushReady(task);
    }
    task.state = .ready;
}
