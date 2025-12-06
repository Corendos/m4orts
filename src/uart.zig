const std = @import("std");

const microzig = @import("microzig");

const Uart = @This();

pub fn writeByte(c: u8) void {
    while (microzig.chip.peripherals.SERCOM0.USART_INT.INTFLAG.read().DRE != 1) {}
    microzig.chip.peripherals.SERCOM0.USART_INT.DATA.write_raw(@intCast(c));
}

pub fn write(str: []const u8) void {
    for (str) |c| {
        if (c != '\n') {
            writeByte(c);
        } else {
            writeByte('\r');
            writeByte('\n');
        }
    }
    while (microzig.chip.peripherals.SERCOM0.USART_INT.INTFLAG.read().TXC != 1) {}
}

//pub fn uartInterruptHandler() callconv(.c) void {
//    const flags = microzig.chip.peripherals.SERCOM0.USART_INT.INTFLAG.read();
//    if (flags.RXC == 1) {
//        const data = @as(u8, @truncate(microzig.chip.peripherals.SERCOM0.USART_INT.DATA.read().DATA));
//        uart_data.rx_buffer.write(data) catch {};
//    }
//
//    if (flags.DRE == 1) {
//        if (uart_data.tx_buffer.read()) |byte| {
//            microzig.chip.peripherals.SERCOM0.USART_INT.DATA.write_raw(byte);
//        } else {
//            //DRE is bit 0
//            microzig.chip.peripherals.SERCOM0.USART_INT.INTENCLR.write_raw(0b0000_0001);
//        }
//    }
//}

var global_rx_buffer: [256]u8 = undefined;
var global_tx_buffer: [256]u8 = undefined;
//pub var uart_data: UartData = .{
//    .rx_buffer = .{ .data = &global_rx_buffer, .write_index = 0, .read_index = 0 },
//    .tx_buffer = .{ .data = &global_tx_buffer, .write_index = 0, .read_index = 0 },
//};

pub const UartData = struct {
    rx_buffer: std.RingBuffer,
    tx_buffer: std.RingBuffer,
};

pub const SimpleUartWriter = struct {
    interface: std.Io.Writer,

    pub fn init() SimpleUartWriter {
        return .{
            .interface = .{
                .end = 0,
                .buffer = &.{},
                .vtable = &.{
                    .drain = drain,
                },
            },
        };
    }

    pub fn drain(w: *std.Io.Writer, data: []const []const u8, splat: usize) std.Io.Writer.Error!usize {
        _ = w; // autofix
        _ = splat; // autofix
        Uart.write(data[0]);
        return data[0].len;
    }
};

pub fn configure() void {
    // Enable SERCOM0
    // PB24 is SERCOM0/PAD0
    // PB25 is SERCOM0/PAD1
    // PC24 is SERCOM0/PAD2
    // PC25 is SERCOM0/PAD3
    microzig.chip.peripherals.MCLK.APBAMASK.modify(.{ .SERCOM0_ = 1 });

    microzig.chip.peripherals.PORT.GROUP[1].PINCFG[24].modify(.{ .PMUXEN = 1 });
    microzig.chip.peripherals.PORT.GROUP[1].PINCFG[25].modify(.{ .PMUXEN = 1 });
    microzig.chip.peripherals.PORT.GROUP[1].PMUX[12].modify(.{ .PMUXE = .C, .PMUXO = .C });
    microzig.chip.peripherals.SERCOM0.USART_INT.CTRLA.modify(.{
        .MODE = .USART_INT_CLK,
        .CMODE = .ASYNC,
        .RXPO = .PAD1,
        .TXPO = .PAD2,
        .DORD = .LSB,
        .FORM = .USART_FRAME_NO_PARITY,
    });
    microzig.chip.peripherals.SERCOM0.USART_INT.CTRLB.modify(.{
        .CHSIZE = .@"8_BIT",
        .SBMODE = .@"1_BIT",
    });
    microzig.chip.peripherals.SERCOM0.USART_INT.BAUD.write_raw(45403);
    microzig.chip.peripherals.SERCOM0.USART_INT.CTRLB.modify(.{ .RXEN = 1, .TXEN = 1 });
    microzig.chip.peripherals.SERCOM0.USART_INT.CTRLA.modify(.{ .ENABLE = 1 });
    while (microzig.chip.peripherals.SERCOM0.USART_INT.SYNCBUSY.read().ENABLE == 1) {}

    microzig.cpu.interrupt.enable(.SERCOM0_SERCOM0_0);
    microzig.cpu.interrupt.enable(.SERCOM0_SERCOM0_1);
    microzig.cpu.interrupt.enable(.SERCOM0_SERCOM0_2);
    microzig.cpu.interrupt.enable(.SERCOM0_SERCOM0_OTHER);

    // RXC is bit 2
    microzig.chip.peripherals.SERCOM0.USART_INT.INTENSET.write_raw(0b0000_0100);
}
