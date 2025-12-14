const std = @import("std");

const microzig = @import("microzig");
const peripherals = microzig.chip.peripherals;

const config = @import("config.zig");
const uart = @import("uart.zig");
const debug = @import("debug.zig");

pub const Syscall = enum(u8) {
    invalid,
    yield,
    sleep,
    semaphore_init,
    semaphore_wait,
    semaphore_signal,
    get_time,
    uart_read,
    uart_write,
};

pub const Result = enum(u32) {
    ok,
    err,
    invalid_argument,
};

const semaphore_count = 16;
var semaphores: [semaphore_count]Semaphore = @splat(Semaphore{});

pub const Semaphore = struct {
    count: i32 = 0,
    wait_queue: std.bit_set.IntegerBitSet(16) = .initEmpty(),
};

pub const WaitIndex = enum(u8) {
    unused = 0xff,
    _,

    pub fn toInt(self: WaitIndex) u8 {
        return @intFromEnum(self);
    }
};

pub inline fn yield() void {
    _ = syscall0(Syscall.yield);
}

pub fn sleep(tick: u32) callconv(.c) Result {
    return @enumFromInt(syscall1(Syscall.sleep, tick));
}

pub fn semaphoreInit(semaphore_id: u32, value: i32) callconv(.c) Result {
    return @enumFromInt(syscall2(Syscall.semaphore_init, semaphore_id, @bitCast(value)));
}

pub fn semaphoreWait(semaphore_id: u32) callconv(.c) Result {
    return @enumFromInt(syscall1(Syscall.semaphore_wait, semaphore_id));
}

pub fn semaphoreSignal(semaphore_id: u32) callconv(.c) Result {
    return @enumFromInt(syscall1(Syscall.semaphore_signal, semaphore_id));
}

pub fn uartRead(buf: [*]u8, buf_len: *u32) Result {
    if (uart.uart_0_context.rx_buffer.empty()) {
        // Do the syscall
        const result: Result = @enumFromInt(syscall0(Syscall.uart_read));
        if (result != .ok) return result;
    }

    var i: u32 = 0;
    while (i < buf_len.*) : (i += 1) {
        const byte = uart.uart_0_context.rx_buffer.pop() orelse break;
        buf[i] = byte;
    }

    buf_len.* = i;
    return .ok;
}

pub fn uartWrite(buf: [*]const u8, buf_len: *u32) Result {
    // Do the syscall
    const result: Result = @enumFromInt(syscall0(Syscall.uart_write));
    if (result != .ok) return result;

    var i: u32 = 0;
    while (i < buf_len.*) : (i += 1) {
        if (!uart.uart_0_context.tx_buffer.push(buf[i])) break;
        // DRE is bit 0
        microzig.chip.peripherals.SERCOM0.USART_INT.INTENSET.write_raw(0b0000_0001);
    }

    buf_len.* = i;
    return .ok;
}

pub fn getTime() callconv(.c) u64 {
    var data: u64 = undefined;
    const addr: u32 = @intFromPtr(&data);
    _ = syscall1(Syscall.get_time, addr);
    return @bitCast(data);
}

pub fn nakedServiceCallHandler() callconv(.naked) void {
    asm volatile (
        \\ldr r0, [%[current_task_id_ptr]]
        \\push {lr}
        \\bl getTaskFromId
        \\pop {lr}
        \\mrs r1, psp
        \\push {lr}
        \\bl serviceCallHandler
        \\pop {lr}
        \\bx lr
        :
        : [current_task_id_ptr] "r" (&current_task_id),
        : .{ .r0 = true, .r1 = true });
}

fn semaphoreInitSyscall(context: *Context) bool {
    const semaphore_id = context.r1;
    if (semaphore_id > semaphore_count) {
        context.r0 = @intFromEnum(Result.invalid_argument);
        return false;
    }
    const semaphore_value: i32 = @bitCast(context.r2);
    const semaphore: *Semaphore = &semaphores[semaphore_id];
    semaphore.count = semaphore_value;
    semaphore.wait_queue = .initEmpty();
    context.r0 = @intFromEnum(Result.ok);

    return false;
}

fn semaphoreWaitSyscall(task: *Task, context: *Context) bool {
    const semaphore_id = context.r1;
    if (semaphore_id > semaphore_count) {
        context.r0 = @intFromEnum(Result.invalid_argument);
        return false;
    }

    const semaphore: *Semaphore = &semaphores[semaphore_id];
    microzig.cpu.interrupt.disable_interrupts();
    defer microzig.cpu.interrupt.enable_interrupts();

    var need_reschedule: bool = false;
    if (semaphore.count <= 0) {
        task.current_syscall = .semaphore_wait;
        task.state = .sleeping;
        if (task.id.index == 3) {
            debug.enableDebugLed();
        }
        semaphore.wait_queue.set(task.id.index);
        need_reschedule = true;
    } else {
        context.r0 = @intFromEnum(Result.ok);
        semaphore.count -= 1;
    }
    return need_reschedule;
}

fn semaphoreSignalSyscall(context: *Context) bool {
    const semaphore_id = context.r1;
    if (semaphore_id > semaphore_count) {
        context.r0 = @intFromEnum(Result.invalid_argument);
        return false;
    }
    const semaphore: *Semaphore = &semaphores[semaphore_id];
    microzig.cpu.interrupt.disable_interrupts();
    defer microzig.cpu.interrupt.enable_interrupts();

    semaphore.count += 1;
    var need_reschedule: bool = false;
    if (semaphore.count > 0) {
        if (semaphore.wait_queue.findFirstSet()) |task_index| {
            semaphore.wait_queue.unset(task_index);
            const wakeup_task = getTaskFromIndex(task_index);
            std.debug.assert(wakeup_task.state == .sleeping);
            std.debug.assert(wakeup_task.current_syscall == .semaphore_wait);
            wakeup_task.current_syscall = .invalid;
            wakeup_task.state = .ready;
            semaphore.count -= 1;
            const extended_context = wakeup_task.savedExtendedContext();
            extended_context.r0 = @intFromEnum(Result.ok);
            need_reschedule = false;
        }
    }
    context.r0 = @intFromEnum(Result.ok);
    return need_reschedule;
}

export fn serviceCallHandler(task: *Task, stack_pointer: u32) callconv(.c) void {
    const context: *Context = @ptrFromInt(stack_pointer);
    const syscall: Syscall = @enumFromInt(context.r0);
    var need_reschedule: bool = false;
    switch (syscall) {
        .yield => {
            task.state = .ready;
            need_reschedule = true;
        },
        .sleep => {
            const ticks = context.r1;
            if (ticks > 0) {
                task.state = .sleeping;
                task.sleeping = ticks;
                need_reschedule = true;
            } else {
                context.r0 = @intFromEnum(Result.ok);
            }
        },
        .semaphore_init => {
            need_reschedule = semaphoreInitSyscall(context);
        },
        .semaphore_wait => {
            need_reschedule = semaphoreWaitSyscall(task, context);
        },
        .semaphore_signal => {
            need_reschedule = semaphoreSignalSyscall(context);
        },
        .get_time => {
            microzig.cpu.interrupt.disable_interrupts();
            defer microzig.cpu.interrupt.enable_interrupts();

            const counter_value: u24 = peripherals.SysTick.CVR.read().CURRENT;
            const period_elapsed = config.tick_period - 1 - counter_value;
            const ns_per_period = 1_000_000_000 / config.clock_frequency;
            const elapsed_ns: u64 = @as(u64, tick_count) * std.time.ns_per_ms + period_elapsed * ns_per_period;
            const return_value: *u64 = @ptrFromInt(context.r1);
            return_value.* = elapsed_ns;
        },
        .uart_read => {
            microzig.cpu.interrupt.disable_interrupts();
            defer microzig.cpu.interrupt.enable_interrupts();

            if (!uart.uart_0_context.rx_buffer.empty()) {
                context.r0 = @intFromEnum(Result.ok);
            } else {
                uart.uart_0_context.rx_wait = @enumFromInt(task.id.index);
                task.current_syscall = .uart_read;
                task.state = .sleeping;
                need_reschedule = true;
            }
        },
        .uart_write => {
            microzig.cpu.interrupt.disable_interrupts();
            defer microzig.cpu.interrupt.enable_interrupts();

            if (!uart.uart_0_context.tx_buffer.full()) {
                context.r0 = @intFromEnum(Result.ok);
            } else {
                uart.uart_0_context.tx_wait = @enumFromInt(task.id.index);
                task.current_syscall = .uart_write;
                task.state = .sleeping;
                need_reschedule = true;
            }
        },
        else => unreachable,
    }

    if (need_reschedule) {
        requestPendSv();
    }
}

pub inline fn requestPendSv() void {
    microzig.chip.peripherals.SystemControl.ICSR.write_raw(1 << 28);
}

pub fn syscall0(syscall: Syscall) callconv(.c) u32 {
    const result = asm volatile ("svc #0"
        : [ret] "={r0}" (-> u32),
        : [r0] "{r0}" (@intFromEnum(syscall)),
        : .{ .r0 = true, .memory = true });
    return result;
}

pub fn syscall1(syscall: Syscall, r1: u32) callconv(.c) u32 {
    const result = asm volatile ("svc #0"
        : [ret] "={r0}" (-> u32),
        : [r0] "{r0}" (@intFromEnum(syscall)),
          [r1] "{r1}" (r1),
        : .{ .r0 = true, .r1 = true, .memory = true });
    return result;
}

pub fn syscall2(syscall: Syscall, r1: u32, r2: u32) callconv(.c) u32 {
    const result = asm volatile ("svc #0"
        : [ret] "={r0}" (-> u32),
        : [r0] "{r0}" (@intFromEnum(syscall)),
          [r1] "{r1}" (r1),
          [r2] "{r2}" (r2),
        : .{ .r0 = true, .r1 = true, .r2 = true, .memory = true });
    return result;
}

pub fn customHandler() callconv(.c) void {
    const psp = asm volatile ("mrs %[res], psp"
        : [res] "=r" (-> u32),
    );
    const ufsr = microzig.chip.peripherals.SystemControl.CFSR.read();
    const hfsr = microzig.chip.peripherals.SystemControl.HFSR.read();
    const mmfar = microzig.chip.peripherals.SystemControl.MMFAR.read();
    std.log.err("hfsr: {any}", .{hfsr});
    std.log.err("ufsr: {any}", .{ufsr});
    std.log.err("mmfar: 0x{x:0>8}", .{mmfar.ADDRESS});
    std.log.err("psp: 0x{x:0>8}", .{psp});
    @panic("HardFault");
}

inline fn setProcessSP(sp: u32) void {
    asm volatile (
        \\msr psp, %[sp]
        :
        : [sp] "r" (sp),
    );
}

pub var tick_count: u32 = 0;

pub fn sysTickHandler() callconv(.c) void {
    tick_count += 1;
    const counter_value: u24 = peripherals.SysTick.CVR.read().CURRENT;
    const period_elapsed = config.tick_period - 1 - counter_value;
    const ns_per_period = 1_000_000_000 / config.clock_frequency;
    const elapsed_ns: u64 = @as(u64, tick_count) * std.time.ns_per_ms + period_elapsed * ns_per_period;
    //peripherals.TC0.COUNT32.CTRLBSET.write(.{ .DIR = 0, .LUPD = 0, .ONESHOT = 0, .CMD = .READSYNC });
    //while (peripherals.TC0.COUNT32.SYNCBUSY.read().CTRLB != 0) {}
    //while (peripherals.TC0.COUNT32.CTRLBSET.read().CMD != .NONE) {}
    //const counter_value = peripherals.TC0.COUNT32.COUNT.read().COUNT;
    //const elapsed_ms: f32 = @as(f32, @floatFromInt(total_counter)) / 120_000;

    _ = elapsed_ns;
    //std.log.info("SysTick ! {d} {d}ms", .{ counter_value, elapsed_ns });

    for (0..task_count) |i| {
        const task = getTaskFromIndex(i);
        if (task.state == .sleeping and task.sleeping > 0) {
            task.sleeping -= 1;
            if (task.sleeping == 0) {
                task.state = .ready;
                const context = task.savedContext();
                context.r0 = @intFromEnum(Result.ok);
            }
        }
    }

    const task = getTaskFromId(current_task_id);
    task.state = .ready;
    requestPendSv();
}

pub export fn pickNextTask() callconv(.c) void {
    const start_index: usize = current_task_id.index;

    for (0..task_count) |i| {
        const index = (start_index + i + 1) % task_count;
        const task = getTaskFromIndex(index);
        if (task.state == .ready) {
            current_task_id = task.id;
            break;
        }
    }

    const task = getTaskFromId(current_task_id);
    std.debug.assert(task.state == .ready);
}

pub const TaskState = enum(u8) {
    invalid,
    running,
    sleeping,
    ready,
    finished,
};

pub const TaskId = packed struct(u16) {
    index: u8 = 0,
    generation: u8 = 0,

    pub fn zero() TaskId {
        return .{};
    }

    pub fn raw(self: TaskId) u16 {
        return @bitCast(self);
    }
};

pub const Context = packed struct {
    r0: u32,
    r1: u32,
    r2: u32,
    r3: u32,
    r12: u32,
    lr: u32,
    pc: u32,
    xpsr: u32,

    pub fn format(self: Context, comptime fmt: []const u8, options: std.fmt.FormatOptions, writer: anytype) !void {
        _ = fmt; // autofix
        _ = options; // autofix
        try writer.print("{s}{{ .r0 = 0x{x:0>8}, .r1 = 0x{x:0>8}, .r2 = 0x{x:0>8}, .r3 = 0x{x:0>8}, .r12 = 0x{x:0>8}, .lr = 0x{x:0>8}, .pc = 0x{x:0>8}, .xpsr = 0x{x:0>8} }}", .{
            @typeName(Context),
            self.r0,
            self.r1,
            self.r2,
            self.r3,
            self.r12,
            self.lr,
            self.pc,
            self.xpsr,
        });
    }
};

pub const ExtendedContext = packed struct {
    r4: u32,
    r5: u32,
    r6: u32,
    r7: u32,
    r8: u32,
    r9: u32,
    r10: u32,
    r11: u32,
    r0: u32,
    r1: u32,
    r2: u32,
    r3: u32,
    r12: u32,
    lr: u32,
    pc: u32,
    xpsr: u32,
};

comptime {
    std.debug.assert(@sizeOf(Context) == 0x20);
    std.debug.assert(@sizeOf(ExtendedContext) == 0x40);
}

pub const Task = extern struct {
    stack_pointer: u32 = 0,
    id: TaskId = .zero(),
    state: TaskState = .invalid,
    current_syscall: Syscall = .invalid,
    sleeping: u32 = 0,

    pub fn create(entrypoint: *const fn () callconv(.c) void) !*Task {
        const task_index = for (0..task_count) |i| {
            const task = getTaskFromIndex(i);
            if (task.state == .invalid or task.state == .finished) break i;
        } else return error.ResourceExhausted;

        const task_base = task_array_base + task_index * task_stack_size;
        const task_sp = task_base + task_stack_size - @sizeOf(ExtendedContext);
        const context: *ExtendedContext = @ptrFromInt(task_sp);
        context.* = .{
            .xpsr = 0x01000000,
            .pc = @intCast(@intFromPtr(entrypoint)),
            .lr = 0xFFFF_FFFD,
            .r12 = 0,
            .r3 = 0,
            .r2 = 0,
            .r1 = 0,
            .r0 = 0,
            .r11 = 0,
            .r10 = 0,
            .r9 = 0,
            .r8 = 0,
            .r7 = 0,
            .r6 = 0,
            .r5 = 0,
            .r4 = 0,
        };
        const task: *Task = @ptrFromInt(task_base);
        const old_task_id = task.id;
        task.* = .{
            .stack_pointer = task_sp,
            .state = .ready,
            .id = TaskId{ .index = @intCast(task_index), .generation = old_task_id.generation +% 1 },
        };

        return task;
    }

    pub fn savedContext(self: Task) *Context {
        return @ptrFromInt(self.stack_pointer);
    }

    pub fn savedExtendedContext(self: Task) *ExtendedContext {
        return @ptrFromInt(self.stack_pointer);
    }
};

const task_array_base: usize = 0x2003_0000;
const task_stack_size = 4096;
const task_count = 16;
pub export var current_task_id: TaskId = .zero();

pub export fn getTaskFromIndex(index: usize) callconv(.c) *Task {
    std.debug.assert(index < task_count);
    return @ptrFromInt(task_array_base + index * task_stack_size);
}

pub export fn getTaskFromId(id: TaskId) callconv(.c) *Task {
    std.debug.assert(id.index < task_count);
    const index: usize = id.index;
    const task: *Task = @ptrFromInt(task_array_base + index * task_stack_size);
    std.debug.assert(task.id == id);
    return task;
}

pub fn initTaskArray() void {
    for (0..task_count) |i| {
        const task_address: usize = task_array_base + task_stack_size * i;
        const task: *Task = @ptrFromInt(task_address);
        task.* = .{};
    }
}

fn idleTask() callconv(.c) void {
    while (true) {
        std.log.info("Idling...", .{});
        //asm volatile ("wfi");
    }
    unreachable;
}

pub fn initIdleTask() void {
    const idle_task_address = task_array_base;
    const idle_task: *Task = @ptrFromInt(idle_task_address);
    const idle_task_sp = idle_task_address + task_stack_size - @sizeOf(Context);
    const context: *Context = @ptrFromInt(idle_task_sp);
    context.* = .{
        .xpsr = 0x01000000,
        .pc = @intCast(@intFromPtr(&idleTask)),
        .lr = 0xFFFF_FFFD,
        .r12 = 0,
        .r3 = 0,
        .r2 = 0,
        .r1 = 0,
        .r0 = 0,
    };
    idle_task.* = .{
        .stack_pointer = idle_task_sp,
        .id = .{ .index = 0, .generation = 0 },
        .state = .ready,
    };
    current_task_id = idle_task.id;
    setProcessSP(idle_task_sp);
}
