const std = @import("std");

const microzig = @import("microzig");
pub const panic = microzig.panic;

const debug = @import("debug.zig");
const uart = @import("uart.zig");

pub const std_options = microzig.std_options(.{});
pub const microzig_options: microzig.Options = .{
    .interrupts = .{
        .Reset = .{ .c = microzig.cpu.startup_logic._start },
        .PendSV = .{ .naked = pendSvHandler },
        .SysTick = .{ .c = sysTickHandler },
        .SERCOM0_SERCOM0_2 = .{ .c = receiveHandler },
        .SVCall = .{ .naked = svcCallHandler },
    },
};

comptime {
    _ = microzig.export_startup();
}

fn receiveHandler() callconv(.c) void {
    microzig.chip.peripherals.SERCOM0.USART_INT.INTENCLR.write_raw(0b0000_0100);
}

fn defaultHandler() callconv(.c) void {
    @panic("unhandled interrupt");
}

pub fn main() !void {
    enableFpu();
    enableDebugCounter();
    debug.configureDebugLed();
    idle_task = .create(idleTask, &idle_stack, 0);
    const task_a: Task = .create(taskA, &stacks[task_count], 1);
    addTask(task_a);
    const task_b: Task = .create(taskB, &stacks[task_count], 1);
    addTask(task_b);
    start();
}

const Task = struct {
    sp: [*]u32,
    state: State,
    priority: u8 = 0,
    base_priority: u8 = 0,
    owned_mutex: ?*Mutex = null,

    pub const State = union(enum) {
        ready,
        running,
        sleeping: u32,
        blocked: ?u32,
    };

    pub fn create(entry: TaskEntry, stack: []align(8) u32, priority: u8) Task {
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
    fn effectivePriority(self: *const Task) u8 {
        var max_priority: u8 = self.base_priority;

        var owned_mutex: ?*Mutex = self.owned_mutex;
        while (owned_mutex != null) {
            if (owned_mutex.?.highestWaitingPriority()) |priority| {
                max_priority = @max(max_priority, priority);
            }
            owned_mutex = owned_mutex.?.next_owned;
        }

        return max_priority;
    }
};

const max_tasks = 16;

var tasks: [max_tasks]Task = undefined;
var task_count: usize = 0;
var current_task_index: ?usize = null;

var stacks: [max_tasks][256]u32 align(8) = undefined;

var idle_task: Task = undefined;
var idle_stack: [64]u32 align(8) = undefined;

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

const initial_xpsr: u32 = 0x01000000;

fn addTask(task: Task) void {
    if (task_count >= max_tasks) @panic("Too many tasks");
    tasks[task_count] = task;
    task_count += 1;
}

export fn schedule(current_sp: [*]u32) [*]u32 {
    if (current_task_index) |ct| {
        const task = &tasks[ct];
        task.sp = current_sp;
        if (task.state == .running) {
            task.state = .ready;
        }
    } else {
        idle_task.sp = current_sp;
        idle_task.state = .ready;
    }

    var next_task: ?usize = null;
    var next_task_priority: ?u8 = null;
    for (1..task_count + 1) |i| {
        const ct = current_task_index orelse 0;
        const wrapped_index = (ct + i) % task_count;
        const candidate = tasks[wrapped_index];
        if (candidate.state == .ready) {
            if (next_task_priority == null or next_task_priority.? < candidate.priority) {
                next_task = wrapped_index;
                next_task_priority = candidate.priority;
            }
        }
    }

    if (next_task) |nt| {
        current_task_index = nt;
        tasks[nt].state = .running;
        return tasks[nt].sp;
    } else {
        current_task_index = null;
        idle_task.state = .running;
        return idle_task.sp;
    }
}

fn start() noreturn {
    if (task_count == 0) @panic("No task");
    microzig.chip.peripherals.SystemControl.SHPR3.modify_one("PRI_14", 0xFF);
    microzig.chip.peripherals.SystemControl.SHPR3.modify_one("PRI_15", 0xFF);
    var task_index: ?usize = null;
    var task_priority: ?u8 = null;
    for (tasks[0..task_count], 0..) |task, index| {
        if (task.state == .ready) {
            if (task_priority == null or task_priority.? < task.priority) {
                task_priority = task.priority;
                task_index = index;
            }
        }
    }
    const sp = if (task_index) |index| b: {
        tasks[index].state = .running;
        current_task_index = index;
        break :b tasks[index].sp;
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

fn svcCallHandler() callconv(.naked) void {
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

fn pendSvHandler() callconv(.naked) void {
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

fn sysTickHandler() callconv(.c) void {
    const prev = enterCritical();
    defer exitCritical(prev);

    for (tasks[0..task_count]) |*task| {
        switch (task.state) {
            .sleeping => |*countdown| {
                countdown.* -= 1;
                if (countdown.* == 0) {
                    task.state = .ready;
                }
            },
            .blocked => |*maybe_countdown| {
                if (maybe_countdown.*) |*countdown| {
                    countdown.* -= 1;
                    if (countdown.* == 0) {
                        task.state = .ready;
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

fn readRegister(comptime register: []const u8) u32 {
    return asm volatile ("mrs %[ret], " ++ register
        : [ret] "=r" (-> u32),
    );
}

const DataType = f32;
const delta: DataType = if (DataType == u32) 1 else 0.1;
var counter: DataType = 0;

var t0: u32 = 0;
var t1: u32 = 0;
var timing: u32 = 0;
var max_timing: u32 = std.math.minInt(u32);
var min_timing: u32 = std.math.maxInt(u32);

fn taskA() noreturn {
    const ptr: *volatile DataType = &counter;
    for (0..10000) |_| {
        const value = ptr.*;
        asm volatile (
            \\movw    r1, #4100       @ 0x1004
            \\movt    r1, #57344      @ 0xe000
            \\ldr     r1, [r1, #0]
            \\add     r1, r1, #5
            \\str     r1, [%[t0_addr]]
            \\bl yield
            :
            : [t0_addr] "r" (&t0),
            : .{
              .memory = true,
              .r0 = true,
              .r1 = true,
              .r2 = true,
              .r3 = true,
              .r12 = true,
              .lr = true,
            });
        ptr.* = value + delta;
    }
    while (true) {
        asm volatile ("nop");
    }
}

fn taskB() noreturn {
    const ptr: *volatile DataType = &counter;
    for (0..10000) |_| {
        const value = ptr.*;
        asm volatile (
            \\movw    r0, #4100       @ 0x1004
            \\movt    r0, #57344      @ 0xe000
            \\push    {r0,r7}
            \\bl      yield
            \\pop    {r0,r7}
            \\ldr     r2, [r0, #0]
            \\str     r2, [%[t1_addr]]
            :
            : [t1_addr] "r" (&t1),
            : .{
              .memory = true,
              .r0 = true,
              .r1 = true,
              .r2 = true,
              .r3 = true,
              .r12 = true,
              .lr = true,
            });
        timing = t1 -% t0;
        if (timing > max_timing) {
            max_timing = timing;
        }
        if (timing < min_timing) {
            min_timing = timing;
        }
        ptr.* = value + delta;
    }
    while (true) {
        asm volatile ("nop");
    }
}

fn idleTask() noreturn {
    while (true) {
        asm volatile ("wfi");
    }
}

const kernel_basepri: u32 = 4 << 5;

fn enterCritical() u32 {
    return asm volatile (
        \\mrs %[ret], basepri
        \\msr basepri_max, %[pri]
        : [ret] "=&r" (-> u32),
        : [pri] "r" (kernel_basepri),
        : .{ .memory = true });
}

fn exitCritical(prev: u32) void {
    asm volatile ("msr basepri, %[prev]"
        :
        : [prev] "r" (prev),
        : .{ .memory = true });
}

fn sleep(ticks: u32) void {
    if (ticks == 0) return;
    const prev = enterCritical();
    defer exitCritical(prev);
    tasks[current_task_index.?].state = .{ .sleeping = ticks };
    yield();
}

pub const Mutex = struct {
    owner_index: ?usize = null,
    waiting: std.bit_set.Static(max_tasks) = .empty,

    next_owned: ?*Mutex = null,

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
            self.next_owned = tasks[cti].owned_mutex;
            tasks[cti].owned_mutex = self;
        } else {
            // If someone is currently owning the mutex, we put ourselves in the waitlist
            // and mark ourselves blocked
            self.waiting.set(cti);
            tasks[cti].state = .{ .blocked = null };

            // If the task currently owning the mutex has a lower priority, temporarily boost
            // its priority to avoid priority inversion.
            const owner_task = &tasks[self.owner_index.?];
            if (owner_task.priority < tasks[cti].priority) {
                owner_task.priority = tasks[cti].priority;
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
        removeFromLinkedList(&current_task.owned_mutex, self);

        if (popHighestPriorityWaiter(&self.waiting)) |next_index| {
            const next_task = &tasks[next_index];

            // Make the next task owner of the mutex so that when it's rescheduled again
            // it has ownership
            self.owner_index = next_index;
            next_task.state = .ready;

            // Add this mutex to the list of owned mutex of the task
            // We add it at the beginning as it's simpler
            self.next_owned = next_task.owned_mutex;
            next_task.owned_mutex = self;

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

    fn highestWaitingPriority(self: *Mutex) ?u8 {
        var priority: ?u8 = null;
        var it = self.waiting.iterator(.{});
        while (it.next()) |index| {
            if (priority == null or priority.? < tasks[index].priority) {
                priority = tasks[index].priority;
            }
        }
        return priority;
    }
};

fn removeFromLinkedList(initial: *?*Mutex, needle: *Mutex) void {
    var current: *?*Mutex = initial;
    while (true) {
        if (current.* == null) {
            @panic("The mutex wasn't in the list of owned mutex");
        }

        if (current.*.? == needle) {
            current.* = needle.next_owned;
            needle.next_owned = null;
            break;
        }
        current = &current.*.?.next_owned;
    }
}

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
            tasks[next].state = .ready;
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

fn enableFpu() void {
    microzig.chip.peripherals.SystemControl.CPACR.modify(.{ .CP10 = .FULL, .CP11 = .FULL });
    asm volatile (
        \\dsb
        \\isb
    );
}

fn enableDebugCounter() void {
    microzig.chip.peripherals.CoreDebug.DEMCR.write_raw(1 << 24);
    microzig.chip.peripherals.DWT.CYCCNT = 0;
    microzig.chip.peripherals.DWT.CTRL.raw |= 1;
}
