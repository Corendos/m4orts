const std = @import("std");

const microzig = @import("microzig");

const hal = @import("hal.zig");
const os = @import("os.zig");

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

pub fn transmitHandler() callconv(.c) void {
    if (uart_0_context.tx_buffer.pop()) |byte| {
        microzig.chip.peripherals.SERCOM0.USART_INT.DATA.write_raw(byte);
    } else {
        // Disable interrupt
        microzig.chip.peripherals.SERCOM0.USART_INT.INTENCLR.write_raw(0b0000_0001);
        if (uart_0_context.tx_wait != .unused) {
            const task_index = uart_0_context.tx_wait.toInt();
            const wakeup_task = os.getTaskFromIndex(task_index);
            std.debug.assert(wakeup_task.state == .sleeping);
            std.debug.assert(wakeup_task.current_syscall == .uart_write);
            wakeup_task.state = .ready;
            wakeup_task.current_syscall = .invalid;
            wakeup_task.savedExtendedContext().r0 = @backingInt(os.Result.ok);
            uart_0_context.tx_wait = .unused;
        }
    }
}

pub fn receiveHandler() callconv(.c) void {
    const data = @as(u8, @truncate(microzig.chip.peripherals.SERCOM0.USART_INT.DATA.read().DATA));
    _ = uart_0_context.rx_buffer.push(data);

    if (uart_0_context.rx_wait != .unused) {
        const task_index = uart_0_context.rx_wait.toInt();
        const wakeup_task = os.getTaskFromIndex(task_index);
        std.debug.assert(wakeup_task.state == .sleeping);
        std.debug.assert(wakeup_task.current_syscall == .uart_read);
        wakeup_task.state = .ready;
        wakeup_task.current_syscall = .invalid;
        wakeup_task.savedExtendedContext().r0 = @backingInt(os.Result.ok);
        uart_0_context.rx_wait = .unused;
    }
}

var global_rx_buffer: [256]u8 = undefined;
var global_tx_buffer: [256]u8 = undefined;
pub var uart_0_context: Context = .{
    .rx_buffer = .{ .data = &global_rx_buffer, .write_index = 0, .read_index = 0 },
    .tx_buffer = .{ .data = &global_tx_buffer, .write_index = 0, .read_index = 0 },
};

pub const RingBuffer = struct {
    data: []u8,
    read_index: usize = 0,
    write_index: usize = 0,

    pub fn push(self: *RingBuffer, byte: u8) bool {
        const stored = self.write_index - self.read_index;
        if (stored == self.data.len) return false;

        const clamped_write_index = self.write_index % self.data.len;
        self.data[clamped_write_index] = byte;
        self.write_index += 1;
        return true;
    }

    pub fn pop(self: *RingBuffer) ?u8 {
        const stored = self.write_index - self.read_index;
        if (stored == 0) return null;

        const clamped_read_index = self.read_index % self.data.len;
        const byte = self.data[clamped_read_index];
        self.read_index += 1;
        return byte;
    }

    pub fn empty(self: *const RingBuffer) bool {
        const stored = self.write_index - self.read_index;
        return stored == 0;
    }

    pub fn full(self: *const RingBuffer) bool {
        const stored = self.write_index - self.read_index;
        return stored == self.data.len;
    }

    pub fn size(self: *const RingBuffer) usize {
        return self.write_index - self.read_index;
    }
};

pub const Context = struct {
    rx_buffer: RingBuffer,
    rx_wait: os.WaitIndex = .unused,
    tx_buffer: RingBuffer,
    tx_wait: os.WaitIndex = .unused,
};

pub const UartData = struct {
    rx_buffer: std.RingBuffer,
    tx_buffer: std.RingBuffer,
};

pub const BlockingUartWriter = struct {
    interface: std.Io.Writer,

    pub fn init() BlockingUartWriter {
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

pub const SimpleUartWriter = struct {
    interface: std.Io.Writer,

    pub fn init(buffer: []u8) SimpleUartWriter {
        return .{
            .interface = .{
                .end = 0,
                .buffer = buffer,
                .vtable = &.{
                    .drain = drain,
                },
            },
        };
    }

    pub fn drain(w: *std.Io.Writer, data: []const []const u8, splat: usize) std.Io.Writer.Error!usize {
        _ = data; // autofix
        _ = splat; // autofix
        var i: u32 = 0;
        while (i < w.end) {
            const buf = w.buffer[i..w.end];
            var len: u32 = buf.len;
            _ = os.uartWrite(buf.ptr, &len);
            i += len;
        }
        w.end = 0;
        return 0;
    }
};

pub const SimpleUartReader = struct {
    interface: std.Io.Reader,

    pub fn init(buffer: []u8) SimpleUartReader {
        return .{
            .interface = .{
                .end = 0,
                .seek = 0,
                .buffer = buffer,
                .vtable = &.{
                    .stream = stream,
                },
            },
        };
    }

    pub fn stream(r: *std.Io.Reader, w: *std.Io.Writer, limit: std.Io.Limit) std.Io.Reader.StreamError!usize {
        _ = w; // autofix
        const buf = r.buffer[r.end..];
        var len: u32 = limit.minInt(buf.len);
        _ = os.uartRead(buf.ptr, &len);
        r.end += len;
        return 0;
    }
};

var uart0_buffer: [256]u8 = undefined;
pub var uart0_writer: SimpleUartWriter = .init(uart0_buffer[0..]);

pub fn configure() void {
    // Enable SERCOM0
    // PB24 is SERCOM0/PAD0
    // PB25 is SERCOM0/PAD1
    // PC24 is SERCOM0/PAD2
    // PC25 is SERCOM0/PAD3
    microzig.chip.peripherals.MCLK.APBAMASK.modify(.{ .SERCOM0_ = 1 });

    microzig.chip.peripherals.GCLK.PCHCTRL[7].modify(.{ .GEN = .GCLK0, .CHEN = 1 });
    while (microzig.chip.peripherals.GCLK.PCHCTRL[7].read().CHEN != 1) {}

    hal.Pin.init(.b, 24).setAlternateFunction(.c);
    hal.Pin.init(.b, 25).setAlternateFunction(.c);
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
