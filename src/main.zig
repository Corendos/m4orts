const std = @import("std");

const microzig = @import("microzig");
const peripherals = microzig.chip.peripherals;

const os = @import("os.zig");
const uart = @import("uart.zig");

extern var microzig_bss_end: u8;

fn getHeapStart() u32 {
    return std.mem.alignForward(u32, @intFromPtr(&microzig_bss_end), 4096);
}

inline fn setProcessSP(sp: u32) void {
    asm volatile (
        \\msr psp, %[sp]
        :
        : [sp] "r" (sp),
    );
}

fn log(
    comptime message_level: std.log.Level,
    comptime scope: @Type(.enum_literal),
    comptime format: []const u8,
    args: anytype,
) void {
    const level_txt = comptime message_level.asText();
    const prefix2 = if (scope == .default) ": " else "(" ++ @tagName(scope) ++ "): ";
    var bw = std.io.BufferedWriter(256, uart.SimpleUartWriter){ .unbuffered_writer = .{} };
    const writer = bw.writer();

    writer.print(level_txt ++ prefix2 ++ format ++ "\n", args) catch return;
    bw.flush() catch return;
}

var tick_count: u32 = 0;
const tick_period: u24 = 12_000_0;
const clock_frequency = 120_000_000;

pub fn sysTickHandler() callconv(.c) void {
    tick_count += 1;
    const counter_value: u24 = peripherals.SysTick.CVR.read().CURRENT;
    const period_elapsed = tick_period - 1 - counter_value;
    const ns_per_period = 1_000_000_000 / clock_frequency;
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
        if (task.state == .sleeping) {
            task.sleeping -= 1;
            if (task.sleeping == 0) {
                task.state = .ready;
                const context = task.savedContext();
                context[8] = @intFromEnum(os.Result.ok);
            }
        }
    }

    const task = getTaskFromId(current_task_id);
    task.state = .ready;
    os.requestPendSv();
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

export fn printValue(value: u32) callconv(.c) void {
    std.log.info("value: 0x{x:0>8}", .{value});
}

pub fn pendSvHandler() callconv(.naked) void {
    asm volatile (
        \\ldr r0, [%[current_task_id]]
        \\
        \\push {r1, r2, r3}
        \\bl getTaskFromId
        \\pop {r1, r2, r3}
        \\
        \\mrs r1, psp
        \\stmdb r1!, {r4-r11}
        \\str r1, [r0]
        \\
        \\push {r0, r1, r2, r3}
        \\bl pickNextTask
        \\pop {r0, r1, r2, r3}
        \\
        \\ldr r0, [%[current_task_id]]
        \\
        \\push {r1, r2, r3}
        \\bl getTaskFromId
        \\pop {r1, r2, r3}
        \\
        \\ldr r1, [r0]
        \\ldmia r1!, {r4-r11}
        \\msr psp, r1
        \\ldr lr, =0xFFFFFFFD
        \\bx lr
        :
        : [current_task_id] "r" (&current_task_id),
        : "r0", "r1", "memory"
    );
}

pub fn task1Main() callconv(.c) void {
    while (true) {
        std.log.info("Hello from task1!", .{});
        const result = os.sleep(100);
        _ = result;
    }
}

pub fn task2Main() callconv(.c) void {
    while (true) {
        std.log.info("Hello from task2!", .{});
        const result = os.sleep(300);
        _ = result;
    }
}

pub fn task3Main() callconv(.c) void {
    while (true) {
        for (0..10) |i| {
            for (0..10) |_| {
                toggleDebugLed();
                _ = os.sleep(i);
                toggleDebugLed();
                _ = os.sleep(10 - i);
            }
        }
        for (0..10) |ni| {
            const i = 10 - ni;
            for (0..10) |_| {
                toggleDebugLed();
                _ = os.sleep(i);
                toggleDebugLed();
                _ = os.sleep(10 - i);
            }
        }
    }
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

pub const microzig_options: microzig.Options = .{
    .interrupts = .{
        .HardFault = microzig.interrupt.Handler{ .c = customHandler },
        .SVCall = microzig.interrupt.Handler{ .naked = os.nakedServiceCallHandler },
        .PendSV = microzig.interrupt.Handler{ .naked = pendSvHandler },
        .SysTick = microzig.interrupt.Handler{ .c = sysTickHandler },
        .SERCOM0_SERCOM0_0 = microzig.interrupt.Handler{ .c = uart.uartInterruptHandler },
        .SERCOM0_SERCOM0_1 = microzig.interrupt.Handler{ .c = uart.uartInterruptHandler },
        .SERCOM0_SERCOM0_2 = microzig.interrupt.Handler{ .c = uart.uartInterruptHandler },
        .SERCOM0_SERCOM0_OTHER = microzig.interrupt.Handler{ .c = uart.uartInterruptHandler },
    },
    .log_level = .info,
    .logFn = log,
};

fn enableFpu() void {
    microzig.chip.peripherals.SystemControl.CPACR.modify(.{ .CP10 = .FULL, .CP11 = .FULL });
}

fn enableDebugLed() void {
    microzig.chip.peripherals.PORT.GROUP[1].OUTSET.write(.{ .OUTSET = 0b00000000_00000000_00000000_00000010 });
}

fn disableDebugLed() void {
    microzig.chip.peripherals.PORT.GROUP[1].OUTCLR.write(.{ .OUTCLR = 0b00000000_00000000_00000000_00000010 });
}

fn toggleDebugLed() void {
    microzig.chip.peripherals.PORT.GROUP[1].OUTTGL.write(.{ .OUTTGL = 0b00000000_00000000_00000000_00000010 });
}

fn configureClocks() void {
    enableDebugLed();

    // Temporarily put GCLK0 on internal oscillator
    microzig.chip.peripherals.GCLK.GENCTRL[0].modify(.{ .SRC = .OSCULP32K });
    while (true) {
        const value = microzig.chip.peripherals.GCLK.SYNCBUSY.read().GENCTRL;
        if (@intFromEnum(value) & @intFromEnum(microzig.chip.types.peripherals.GCLK.GCLK_SYNCBUSY__GENCTRL.GCLK0) == 0) break;
    }

    // Configure GCLK1 to run at 1MHz to source DPLL1
    microzig.chip.peripherals.GCLK.GENCTRL[1].modify(.{ .SRC = .DFLL, .DIVSEL = .DIV1, .DIV = 48, .GENEN = 1 });
    while (true) {
        const value = microzig.chip.peripherals.GCLK.SYNCBUSY.read().GENCTRL;
        if (@intFromEnum(value) & @intFromEnum(microzig.chip.types.peripherals.GCLK.GCLK_SYNCBUSY__GENCTRL.GCLK1) == 0) break;
    }
    microzig.chip.peripherals.GCLK.PCHCTRL[1].modify(.{ .GEN = .GCLK1, .CHEN = 1 });
    while (microzig.chip.peripherals.GCLK.PCHCTRL[1].read().CHEN == 0) {}

    // Configure DPLL1 to run at 120MHz from a 1MHz source
    // Enable DPLL1 and wait for it to be ready
    microzig.chip.peripherals.OSCCTRL.DPLL[0].DPLLCTRLB.write(.{
        .FILTER = .FILTER1,
        .WUF = 0,
        .REFCLK = .GCLK,
        .LTIME = .DEFAULT,
        .LBYPASS = 0,
        .DCOFILTER = .FILTER1,
        .DCOEN = 0,
        .DIV = 0,
    });
    microzig.chip.peripherals.OSCCTRL.DPLL[0].DPLLRATIO.write(.{ .LDR = 120, .LDRFRAC = 0 });
    while (microzig.chip.peripherals.OSCCTRL.DPLL[0].DPLLSYNCBUSY.read().DPLLRATIO != 0) {}

    microzig.chip.peripherals.OSCCTRL.DPLL[0].DPLLCTRLA.write(.{
        .ENABLE = 1,
        .RUNSTDBY = 0,
        .ONDEMAND = 0,
    });
    while (microzig.chip.peripherals.OSCCTRL.DPLL[0].DPLLSYNCBUSY.read().ENABLE != 0) {}
    while (microzig.chip.peripherals.OSCCTRL.DPLL[0].DPLLSTATUS.read().CLKRDY == 0) {}
    disableDebugLed();

    //while (microzig.chip.peripherals.OSCCTRL.DPLL[0].DPLLSTATUS.read().LOCK != 1) {}

    // Configure GCLK2 to run at 48MHz to source UART
    microzig.chip.peripherals.GCLK.GENCTRL[2].modify(.{ .SRC = .DFLL, .GENEN = 1 });
    while (true) {
        const value = microzig.chip.peripherals.GCLK.SYNCBUSY.read().GENCTRL;
        if (@intFromEnum(value) & @intFromEnum(microzig.chip.types.peripherals.GCLK.GCLK_SYNCBUSY__GENCTRL.GCLK2) == 0) break;
    }
    microzig.chip.peripherals.GCLK.PCHCTRL[7].modify(.{ .GEN = .GCLK2, .CHEN = 1 });
    while (microzig.chip.peripherals.GCLK.PCHCTRL[7].read().CHEN != 1) {}

    // Restore GCLK0 to run on DPLL output
    microzig.chip.peripherals.GCLK.GENCTRL[0].modify(.{ .SRC = .DPLL0 });
    while (true) {
        const value = microzig.chip.peripherals.GCLK.SYNCBUSY.read().GENCTRL;
        if (@intFromEnum(value) & @intFromEnum(microzig.chip.types.peripherals.GCLK.GCLK_SYNCBUSY__GENCTRL.GCLK0) == 0) break;
    }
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

    pub fn savedContext(self: Task) [*]u32 {
        return @ptrFromInt(self.stack_pointer);
    }
};

const task_array_base: usize = 0x2003_0000;
const task_stack_size = 4096;
const task_count = 16;
pub export var current_task_id: TaskId = .zero();

export fn getTaskFromIndex(index: usize) callconv(.c) *Task {
    std.debug.assert(index < task_count);
    return @ptrFromInt(task_array_base + index * task_stack_size);
}

export fn getTaskFromId(id: TaskId) callconv(.c) *Task {
    std.debug.assert(id.index < task_count);
    const index: usize = id.index;
    const task: *Task = @ptrFromInt(task_array_base + index * task_stack_size);
    std.debug.assert(task.id == id);
    return task;
}

fn initTaskArray() void {
    for (0..task_count) |i| {
        const task_address: usize = task_array_base + task_stack_size * i;
        const task: *Task = @ptrFromInt(task_address);
        task.* = .{};
    }
}

fn idleTask() callconv(.c) void {
    while (true) {
        //std.log.info("Idling...", .{});
        asm volatile ("wfi");
    }
    unreachable;
}

fn initIdleTask() void {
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

const FPCCR: *volatile microzig.mmio.Mmio(packed struct(u32) { raw: u32 }) = @ptrFromInt(0xE000EF34);

pub fn main() !void {
    enableFpu();
    microzig.chip.peripherals.PORT.GROUP[1].DIRSET.write(.{ .DIRSET = 0b00000000_00000000_00000000_00000010 });
    configureClocks();
    uart.configure();

    std.log.info("FPCCR: 0x{x:0>8}", .{FPCCR.read().raw});
    const control = asm volatile ("mrs %[result], CONTROL"
        : [result] "=r" (-> u32),
    );
    std.log.info("CONTROL: 0x{x:0>8}", .{control});
    std.log.info("CSR: 0x{x:0>8}", .{microzig.chip.peripherals.SysTick.CSR.raw});

    // Set SVCall and PendSV priority to the lowest value
    peripherals.SystemControl.SHPR2.modify(.{ .PRI_11 = 0b11100000 });
    peripherals.SystemControl.SHPR3.modify(.{ .PRI_14 = 0b11100000 });

    std.log.info("SHPR1: 0x{x:0>8}", .{peripherals.SystemControl.SHPR1.raw});
    std.log.info("SHPR2: 0x{x:0>8}", .{peripherals.SystemControl.SHPR2.raw});
    std.log.info("SHPR3: 0x{x:0>8}", .{peripherals.SystemControl.SHPR3.raw});

    //// Enable counter 0 (and counter 1 as it's required in 32 bit mode)
    //peripherals.MCLK.APBAMASK.modify(.{ .TC0_ = 1, .TC1_ = 1 });
    //peripherals.GCLK.PCHCTRL[9].write(.{ .GEN = .GCLK0, .CHEN = 1, .WRTLOCK = 0 });
    //while (peripherals.GCLK.PCHCTRL[9].read().CHEN == 0) {}
    ////peripherals.TC0.COUNT32.INTENSET.write(.{ .OVF = 1, .ERR = 0, .MC0 = 0, .MC1 = 0 });
    //microzig.cpu.interrupt.enable(.TC0_TC0);
    //peripherals.TC0.COUNT32.CTRLA.write(.{
    //    .SWRST = 0,
    //    .ENABLE = 1,
    //    .MODE = .COUNT32,
    //    .PRESCSYNC = .GCLK,
    //    .RUNSTDBY = 1,
    //    .ONDEMAND = 0,
    //    .PRESCALER = .DIV1,
    //    .ALOCK = 0,
    //    .CAPTEN0 = 0,
    //    .CAPTEN1 = 0,
    //    .COPEN0 = 0,
    //    .COPEN1 = 0,
    //    .CAPTMODE0 = .DEFAULT,
    //    .CAPTMODE1 = .DEFAULT,
    //});
    //while (peripherals.TC0.COUNT32.SYNCBUSY.read().ENABLE != 0) {}

    microzig.chip.peripherals.SysTick.RVR.write(.{ .RELOAD = tick_period - 1 });
    microzig.chip.peripherals.SysTick.CVR.write(.{ .CURRENT = 0 });
    microzig.chip.peripherals.SysTick.CSR.modify(.{ .TICKINT = .VALUE_1, .ENABLE = .VALUE_1 });

    //const base_ram_address = 0x0000_4000;
    //const count = 16;

    //for (0..count) |offset| {
    //    const address = base_ram_address + offset * @sizeOf(u32);
    //    const value = @as(*allowzero const u32, @ptrFromInt(address)).*;
    //    const b1: u8 = @intCast((value & 0xFF) >> 0);
    //    const b2: u8 = @intCast((value & 0xFF00) >> 8);
    //    const b3: u8 = @intCast((value & 0xFF0000) >> 16);
    //    const b4: u8 = @intCast((value & 0xFF000000) >> 24);
    //    std.log.info("0x{x:0>8}: 0x{x:0>8} | {c}{c}{c}{c} |", .{
    //        address,
    //        value,
    //        if (std.ascii.isPrint(b1)) b1 else '.',
    //        if (std.ascii.isPrint(b2)) b2 else '.',
    //        if (std.ascii.isPrint(b3)) b3 else '.',
    //        if (std.ascii.isPrint(b4)) b4 else '.',
    //    });
    //}

    //std.log.info("microzig_bss_end: 0x{x:0>8}", .{@intFromPtr(&microzig_bss_end)});
    //const heap_start = getHeapStart();
    //std.log.info("heap_start: 0x{x:0>8}", .{heap_start});
    //const heap_size = 64 * 1024;
    //const heap = b: {
    //    const ptr: [*]u8 = @ptrFromInt(heap_start);
    //    break :b ptr[0..heap_size];
    //};
    //@memset(heap, 0);
    //var arena_state = std.heap.FixedBufferAllocator.init(heap);
    //const arena = arena_state.allocator();

    //const data = try arena.alloc(u8, 256);
    //std.log.info("data: {d}", .{data});

    initTaskArray();
    initIdleTask();

    const task1 = try Task.create(&task1Main);
    const task2 = try Task.create(&task2Main);
    const task3 = try Task.create(&task3Main);
    _ = task1;
    _ = task2;
    _ = task3;

    os.requestPendSv();

    unreachable;
}

fn hang() void {
    while (true) {
        // "this loop has side effects, don't optimize the endless loop away please. thanks!"
        asm volatile ("" ::: "memory");
    }
}
