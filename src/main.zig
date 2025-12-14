const std = @import("std");

const microzig = @import("microzig");
const peripherals = microzig.chip.peripherals;

const debug = @import("debug.zig");

const config = @import("config.zig");
const os = @import("os.zig");
const Task = os.Task;
const uart = @import("uart.zig");

const current_task_id_ptr = &os.current_task_id;

var blocking_log: bool = true;
fn log(
    comptime message_level: std.log.Level,
    comptime scope: @Type(.enum_literal),
    comptime format: []const u8,
    args: anytype,
) void {
    const level_txt = comptime message_level.asText();
    const prefix2 = if (scope == .default) ": " else "(" ++ @tagName(scope) ++ "): ";

    if (blocking_log) {
        var writer: uart.BlockingUartWriter = .init();
        writer.interface.print(level_txt ++ prefix2 ++ format ++ "\n", args) catch return;
        writer.interface.flush() catch return;
    } else {
        uart.uart0_writer.interface.print(level_txt ++ prefix2 ++ format ++ "\n", args) catch return;
        uart.uart0_writer.interface.flush() catch return;
    }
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
        : [current_task_id] "r" (current_task_id_ptr),
        : .{ .r0 = true, .r1 = true, .memory = true });
}

var buf: [256]u8 = undefined;

pub fn task1Main() callconv(.c) void {
    std.log.info("Hello from task1", .{});
    _ = os.semaphoreInit(0, 1);
    while (true) {
        var reader: uart.SimpleUartReader = .init(&buf);
        const slice = reader.interface.takeDelimiterExclusive('\r') catch unreachable;
        std.log.info("Received: {s}", .{slice});
    }
    hang();
}

pub fn task2Main() callconv(.c) void {
    while (true) {
        _ = os.semaphoreWait(0);
        std.log.info("1", .{});
        _ = os.semaphoreSignal(0);
    }
    hang();
}

pub fn task3Main() callconv(.c) void {
    while (true) {
        _ = os.semaphoreWait(0);
        std.log.info("2", .{});
        _ = os.semaphoreSignal(0);
    }
    hang();
}

pub const microzig_options: microzig.Options = .{
    .interrupts = .{
        .HardFault = microzig.interrupt.Handler{ .c = os.customHandler },
        .SVCall = microzig.interrupt.Handler{ .naked = os.nakedServiceCallHandler },
        .PendSV = microzig.interrupt.Handler{ .naked = pendSvHandler },
        .SysTick = microzig.interrupt.Handler{ .c = os.sysTickHandler },
        .SERCOM0_SERCOM0_0 = microzig.interrupt.Handler{ .c = uart.transmitHandler },
        //.SERCOM0_SERCOM0_1 = microzig.interrupt.Handler{ .c = uart.uartInterruptHandler },
        .SERCOM0_SERCOM0_2 = microzig.interrupt.Handler{ .c = uart.receiveHandler },
        //.SERCOM0_SERCOM0_OTHER = microzig.interrupt.Handler{ .c = uart.uartInterruptHandler },
    },
    .log_level = .info,
    .logFn = log,
};

fn enableFpu() void {
    microzig.chip.peripherals.SystemControl.CPACR.modify(.{ .CP10 = .FULL, .CP11 = .FULL });
}

fn configureClocks() void {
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

const FPCCR: *volatile microzig.mmio.Mmio(packed struct(u32) { raw: u32 }) = @ptrFromInt(0xE000EF34);

pub fn main() !void {
    debug.configureDebugLed();
    enableFpu();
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

    microzig.chip.peripherals.SysTick.RVR.write(.{ .RELOAD = config.tick_period - 1 });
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

    os.initTaskArray();
    os.initIdleTask();

    const task1 = try Task.create(&task1Main);
    std.log.info("task1 index: {}", .{task1.id.index});
    //const task2 = try Task.create(&task2Main);
    //std.log.info("task2 index: {}", .{task2.id.index});
    //const task3 = try Task.create(&task3Main);
    //std.log.info("task3 index: {}", .{task3.id.index});

    //blocking_log = false;

    os.requestPendSv();

    unreachable;
}

fn hang() void {
    while (true) {
        // "this loop has side effects, don't optimize the endless loop away please. thanks!"
        asm volatile ("" ::: .{ .memory = true });
    }
}
