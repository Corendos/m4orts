const std = @import("std");

const microzig = @import("microzig");
const peripherals = microzig.chip.peripherals;
const hal = @import("hal.zig");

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

var buf: [256]u8 = undefined;

pub fn task1Main() callconv(.c) void {
    while (true) {
        std.log.info("Hello from task1", .{});
        os.yield2();
    }
    hang();
}

pub fn task2Main() callconv(.c) void {
    while (true) {
        std.log.info("Hello from task2", .{});
        os.yield2();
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
        .PendSV = microzig.interrupt.Handler{ .naked = os.pendSvHandler },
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

    debug.enableDebugLed();

    microzig.chip.peripherals.GCLK.GENCTRL[3].modify(.{
        .SRC = .DPLL0,
        .GENEN = 1,
        .DIVSEL = .DIV1,
        .DIV = 1,
    });
    while (true) {
        const value = microzig.chip.peripherals.GCLK.SYNCBUSY.read().GENCTRL;
        if (@intFromEnum(value) & @intFromEnum(microzig.chip.types.peripherals.GCLK.GCLK_SYNCBUSY__GENCTRL.GCLK3) == 0) break;
    }

    microzig.chip.peripherals.GCLK.GENCTRL[4].modify(.{
        .SRC = .OSCULP32K,
        .GENEN = 1,
        .DIVSEL = .DIV2,
        .DIV = 8,
    });
    while (true) {
        const value = microzig.chip.peripherals.GCLK.SYNCBUSY.read().GENCTRL;
        if (@intFromEnum(value) & @intFromEnum(microzig.chip.types.peripherals.GCLK.GCLK_SYNCBUSY__GENCTRL.GCLK4) == 0) break;
    }
    debug.disableDebugLed();
}

const FPCCR: *volatile microzig.mmio.Mmio(packed struct(u32) { raw: u32 }) = @ptrFromInt(0xE000EF34);

pub fn main() !void {
    debug.configureDebugLed();
    enableFpu();
    configureClocks();
    uart.configure();
    Dma.init();

    const spi = hal.Spi.init();
    const lcd = hal.Lcd.init(
        spi,
        hal.Pin.init(.a, 18),
        hal.Pin.init(.a, 20),
    );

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

    //microzig.chip.peripherals.SysTick.RVR.write(.{ .RELOAD = config.tick_period - 1 });
    //microzig.chip.peripherals.SysTick.CVR.write(.{ .CURRENT = 0 });
    //microzig.chip.peripherals.SysTick.CSR.modify(.{ .TICKINT = .VALUE_1, .ENABLE = .VALUE_1 });

    std.log.info("Sending software reset", .{});
    lcd.send(.{ .software_reset = {} });
    lcd.send(.{ .sleep_out = {} });
    lcd.send(.{ .display_on = {} });
    lcd.send(.{ .memory_access_control = .{ .bgr = 0, .mh = 1 } });
    lcd.send(.{ .pixel_format_set = .@"16bit" });
    lcd.send(.{ .frame_rate_control_normal = .{ .rtna = .@"100Hz", .diva = .@"fosc/2" } });
    std.log.info("Software reset sent", .{});
    const red: u16 = 0b00011111_00000000;
    const blue: u16 = 0b00000_000111_11000;
    //var i: u32 = 0;
    //while (true) : (i += 1) {
    //    if (i % 2 == 0) {
    //        lcd.send(.{ .memory_write = .{ .data = &.{&.{ red, red, red, red }}, .splat = 320 * 240 / 4 } });
    //    } else {
    //        lcd.send(.{ .memory_write = .{ .data = &.{&.{ blue, blue, blue, blue }}, .splat = 320 * 240 / 4 } });
    //    }
    //}

    var line_data_red: [240 * 80]u16 = undefined;
    for (line_data_red[0..]) |*d| d.* = red;
    var line_data_blue: [240 * 80]u16 = undefined;
    for (line_data_blue[0..]) |*d| d.* = blue;

    var i: u32 = 0;
    while (true) : (i += 1) {
        lcd.cs_pin.setState(.low);
        defer lcd.cs_pin.setState(.high);

        lcd.sendCmd(.memory_write);
        lcd.spi.wait();
        lcd.dc_pin.setState(.high);
        defer lcd.dc_pin.setState(.low);

        dma_descriptors[0].BTCTRL.write(.{
            .VALID = 1,
            .EVOSEL = .DISABLE,
            .BLOCKACT = .NOACT,
            .BEATSIZE = .BYTE,
            .SRCINC = 1,
            .DSTINC = 0,
            .STEPSEL = .DST,
            .STEPSIZE = .X1,
        });
        const btcnt = line_data_red.len * 2;
        dma_descriptors[0].BTCNT.write(.{ .BTCNT = btcnt });
        if (i % 2 == 0) {
            dma_descriptors[0].SRCADDR.write_raw(@intCast(@intFromPtr(&line_data_red) + btcnt));
        } else {
            dma_descriptors[0].SRCADDR.write_raw(@intCast(@intFromPtr(&line_data_blue) + btcnt));
        }
        dma_descriptors[0].DSTADDR.write_raw(@intCast(@intFromPtr(&microzig.chip.peripherals.SERCOM1.SPIM.DATA)));

        for (0..4) |_| {
            microzig.chip.peripherals.DMAC.CHANNEL[0].CHINTENSET.write(.{ .TERR = 0, .TCMPL = 1, .SUSP = 0 });
            microzig.chip.peripherals.DMAC.CHANNEL[0].CHCTRLA.write(.{
                .SWRST = 0,
                .ENABLE = 0,
                .RUNSTDBY = 0,
                .TRIGSRC = @enumFromInt(0x07),
                .TRIGACT = .BURST,
                .BURSTLEN = .SINGLE,
                .THRESHOLD = .@"1BEAT",
            });
            microzig.chip.peripherals.DMAC.CHANNEL[0].CHCTRLA.modify_one("ENABLE", 1);

            while (microzig.chip.peripherals.DMAC.CHANNEL[0].CHINTFLAG.read().TCMPL == 0) {}
            microzig.chip.peripherals.DMAC.CHANNEL[0].CHINTFLAG.write(.{ .TCMPL = 1, .SUSP = 0, .TERR = 0 });
        }
        while (microzig.chip.peripherals.SERCOM1.SPIM.INTFLAG.read().TXC == 0) {}
    }
    std.log.info("Done !", .{});
    hang();
}

fn hang() void {
    while (true) {
        // "this loop has side effects, don't optimize the endless loop away please. thanks!"
        asm volatile ("" ::: .{ .memory = true });
    }
}

var dma_descriptors: [32]microzig.chip.types.peripherals.DMAC.DMAC_DESCRIPTOR align(8) = undefined;
var dma_descriptors_writeback: [32]microzig.chip.types.peripherals.DMAC.DMAC_DESCRIPTOR align(8) = undefined;

pub const Dma = struct {
    pub fn init() void {
        for (dma_descriptors[0..]) |*descriptor| {
            descriptor.* = std.mem.zeroes(microzig.chip.types.peripherals.DMAC.DMAC_DESCRIPTOR);
        }
        microzig.chip.peripherals.DMAC.BASEADDR.write_raw(@intCast(@intFromPtr(&dma_descriptors)));
        microzig.chip.peripherals.DMAC.WRBADDR.write_raw(@intCast(@intFromPtr(&dma_descriptors_writeback)));
        microzig.chip.peripherals.DMAC.CTRL.write(.{ .SWRST = 0, .DMAENABLE = 1, .LVLEN0 = 1, .LVLEN1 = 1, .LVLEN2 = 1, .LVLEN3 = 1 });

        std.log.info("dma BASEADDR: 0x{x:0>8}", .{microzig.chip.peripherals.DMAC.BASEADDR.read().BASEADDR});
        std.log.info("dma WRBADDR: 0x{x:0>8}", .{microzig.chip.peripherals.DMAC.WRBADDR.read().WRBADDR});
        std.log.info("dma CTRL: {any}", .{microzig.chip.peripherals.DMAC.CTRL.read()});
    }
};
