const microzig = @import("microzig");
const debug = @import("debug.zig");

pub const PeripheralFunction = enum(u4) {
    a,
    b,
    c,
    d,
    e,
    f,
    g,
    h,
    i,
    j,
    k,
    l,
    m,
    n,
};

pub const Port = enum(u2) {
    a,
    b,
    c,
    d,
};

pub const Direction = enum(u1) {
    input,
    output,
};

pub const State = enum(u1) {
    high,
    low,
};

pub const Pin = struct {
    port: Port,
    index: u5,

    pub fn init(port: Port, index: u5) Pin {
        return .{ .port = port, .index = index };
    }

    pub fn setDirection(pin: Pin, direction: Direction) void {
        switch (direction) {
            .input => microzig.chip.peripherals.PORT.GROUP[@intFromEnum(pin.port)].DIRCLR.write_raw(@as(u32, 1) << pin.index),
            .output => microzig.chip.peripherals.PORT.GROUP[@intFromEnum(pin.port)].DIRSET.write_raw(@as(u32, 1) << pin.index),
        }
    }

    pub fn setState(pin: Pin, state: State) void {
        switch (state) {
            .high => microzig.chip.peripherals.PORT.GROUP[@intFromEnum(pin.port)].OUTSET.write_raw(@as(u32, 1) << pin.index),
            .low => microzig.chip.peripherals.PORT.GROUP[@intFromEnum(pin.port)].OUTCLR.write_raw(@as(u32, 1) << pin.index),
        }
    }

    pub fn setAlternateFunction(pin: Pin, f: PeripheralFunction) void {
        microzig.chip.peripherals.PORT.GROUP[@intFromEnum(pin.port)].PINCFG[pin.index].modify(.{ .PMUXEN = 1 });
        const pmux_index = pin.index / 2;
        const pmux = &microzig.chip.peripherals.PORT.GROUP[@intFromEnum(pin.port)].PMUX[pmux_index];
        const odd = pin.index % 2 == 1;
        if (odd) {
            pmux.modify(.{ .PMUXO = @as(microzig.chip.types.peripherals.PORT.PORT_PMUX__PMUXO, @enumFromInt(@intFromEnum(f))) });
        } else {
            pmux.modify(.{ .PMUXE = @as(microzig.chip.types.peripherals.PORT.PORT_PMUX__PMUXE, @enumFromInt(@intFromEnum(f))) });
        }
    }
};

pub const Spi = struct {
    pub fn init() Spi {
        // PA16: PAD0 -> MOSI
        // PA17: PAD1 -> SCK
        // PA18: PAD2 -> SS
        // PA19: PAD3 -> MISO
        // DOPO = 0x0, DIPO = 0x3
        // Alternate function C on pins
        // Activate CLK_SERCOM1_A

        microzig.chip.peripherals.MCLK.APBAMASK.modify(.{ .SERCOM1_ = 1 });

        Pin.init(.a, 16).setAlternateFunction(.c);
        Pin.init(.a, 17).setAlternateFunction(.c);

        // Use GCLK2 as source
        microzig.chip.peripherals.GCLK.PCHCTRL[8].modify(.{ .CHEN = 1, .GEN = .GCLK3 });
        while (microzig.chip.peripherals.GCLK.PCHCTRL[8].read().CHEN != 1) {}

        // 1. Set CTRLA.MODE to Host
        // 2. Select transfer mode (default is good ?)
        // 3. Set CTRLA.FORM
        // 4. Set CTRLA.DIPO
        // 5. Set CTRLA.DOPO
        // 6. Set CTRLB.CHSIZE
        // 7. Set CTRLA.DORD
        // 8. a. Set BAUD
        //    b. Set CTRLB.MSSEN
        // 9. Set CTRLB.RXEN
        // 10. Set CTRLA.ENABLE
        microzig.chip.peripherals.SERCOM1.SPIM.CTRLA.modify(.{
            .MODE = .SPI_MASTER,
            .DOPO = .PAD0,
            .DIPO = .PAD3,
            .FORM = .SPI_FRAME,
            .DORD = .MSB,
        });
        microzig.chip.peripherals.SERCOM1.SPIM.CTRLB.modify(.{
            .MSSEN = 0,
            .CHSIZE = .@"8_BIT",
        });

        microzig.chip.peripherals.SERCOM1.SPIM.BAUD.write(.{
            .BAUD = 3,
        });
        microzig.chip.peripherals.SERCOM1.SPIM.CTRLA.modify_one("ENABLE", 1);
        while (microzig.chip.peripherals.SERCOM1.SPIM.SYNCBUSY.read().ENABLE != 1) {}

        return .{};
    }

    pub fn send(spi: Spi, byte: u8) void {
        _ = spi;
        while (microzig.chip.peripherals.SERCOM1.SPIM.INTFLAG.read().DRE == 0) {}
        microzig.chip.peripherals.SERCOM1.SPIM.DATA.write_raw(byte);
    }

    pub fn wait(spi: Spi) void {
        _ = spi;
        while (microzig.chip.peripherals.SERCOM1.SPIM.INTFLAG.read().TXC != 1) {}
    }
};

pub const Lcd = struct {
    spi: Spi,
    cs_pin: Pin,
    dc_pin: Pin,

    pub fn init(spi: Spi, cs_pin: Pin, dc_pin: Pin) Lcd {
        cs_pin.setDirection(.output);
        cs_pin.setState(.high);
        dc_pin.setDirection(.output);
        return .{ .spi = spi, .cs_pin = cs_pin, .dc_pin = dc_pin };
    }

    pub const CommandKind = enum(u8) {
        nop = 0x00,
        software_reset = 0x01,
        sleep_out = 0x11,
        display_inversion_off = 0x20,
        display_inversion_on = 0x21,
        display_on = 0x29,
        memory_write = 0x2c,
        memory_access_control = 0x36,
        pixel_format_set = 0x3a,
        frame_rate_control_normal = 0xb1,
    };

    pub const MemoryWrite = struct {
        data: []const []const u16,
        splat: u32,
    };

    pub const MemoryAccessControl = packed struct(u8) {
        padding0: u2 = 0,
        mh: u1 = 0,
        bgr: u1 = 0,
        ml: u1 = 0,
        mv: u1 = 0,
        mx: u1 = 0,
        my: u1 = 0,
    };

    pub const PixelFormatSet = enum(u8) {
        @"16bit" = 0b00000101,
        @"18bit" = 0b00000110,
    };

    pub const Rtna = enum(u5) {
        @"119Hz" = 0b10000,
        @"112Hz" = 0b10001,
        @"106Hz" = 0b10010,
        @"100Hz" = 0b10011,
        @"95Hz" = 0b10100,
        @"90Hz" = 0b10101,
        @"86Hz" = 0b10110,
        @"83Hz" = 0b10111,
        @"79Hz" = 0b11000,
        @"76Hz" = 0b11001,
        @"73Hz" = 0b11010,
        @"70Hz" = 0b11011,
        @"68Hz" = 0b11100,
        @"65Hz" = 0b11101,
        @"63Hz" = 0b11110,
        @"61Hz" = 0b11111,
        _,
    };

    pub const DivA = enum(u2) {
        fosc = 0b00,
        @"fosc/2" = 0b01,
        @"fosc/4" = 0b10,
        @"fosc/8" = 0b11,
    };

    pub const FrameRateControl = packed struct(u16) {
        rtna: Rtna = .@"70Hz",
        padding0: u3 = 0,
        diva: DivA = .fosc,
        padding1: u6 = 0,
    };

    pub const Command = union(CommandKind) {
        nop: void,
        software_reset: void,
        sleep_out: void,
        display_inversion_off: void,
        display_inversion_on: void,
        display_on: void,
        memory_write: MemoryWrite,
        memory_access_control: MemoryAccessControl,
        pixel_format_set: PixelFormatSet,
        frame_rate_control_normal: FrameRateControl,
    };

    pub fn send(self: Lcd, command: Command) void {
        self.cs_pin.setState(.low);
        defer self.cs_pin.setState(.high);
        self.dc_pin.setState(.low);
        switch (command) {
            .software_reset => {
                self.spi.send(@intFromEnum(CommandKind.software_reset));
                debug.microSleep(5000);
            },
            .sleep_out => {
                self.spi.send(@intFromEnum(CommandKind.sleep_out));
                debug.microSleep(5000);
            },
            .memory_write => |v| {
                self.spi.send(@intFromEnum(CommandKind.memory_write));
                self.spi.wait();
                self.dc_pin.setState(.high);
                defer self.dc_pin.setState(.low);
                for (v.data, 0..) |v2, i| {
                    const count = if (i == v.data.len - 1) v.splat else 1;
                    for (0..count) |_| {
                        for (v2) |d| {
                            const high_byte: u8 = @intCast((d & 0xff00) >> 8);
                            const low_byte: u8 = @intCast(d & 0xff);
                            self.spi.send(high_byte);
                            self.spi.send(low_byte);
                        }
                    }
                }
                self.spi.wait();
            },
            .memory_access_control => |v| {
                self.spi.send(@intFromEnum(CommandKind.memory_access_control));
                self.spi.wait();
                self.dc_pin.setState(.high);
                defer self.dc_pin.setState(.low);
                debug.microSleep(1);
                self.spi.send(@bitCast(v));
                self.spi.wait();
            },
            .pixel_format_set => |v| {
                self.spi.send(@intFromEnum(CommandKind.pixel_format_set));
                self.spi.wait();
                self.dc_pin.setState(.high);
                defer self.dc_pin.setState(.low);
                debug.microSleep(1);
                self.spi.send(@intFromEnum(v));
                self.spi.wait();
            },
            .frame_rate_control_normal => |v| {
                self.spi.send(@intFromEnum(CommandKind.frame_rate_control_normal));
                self.spi.wait();
                self.dc_pin.setState(.high);
                defer self.dc_pin.setState(.low);
                debug.microSleep(1);
                const raw_bytes: [2]u8 = @bitCast(v);
                self.spi.send(raw_bytes[1]);
                self.spi.send(raw_bytes[0]);
                self.spi.wait();
            },
            inline else => |_, tag| {
                self.spi.send(@intFromEnum(tag));
                self.spi.wait();
            },
        }
    }
};
