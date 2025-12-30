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

        Pin.init(.a, 16).setAlternateFunction(.c);
        Pin.init(.a, 17).setAlternateFunction(.c);
        Pin.init(.a, 18).setAlternateFunction(.c);
        Pin.init(.a, 19).setAlternateFunction(.c);

        // Use GCLK2 as source
        microzig.chip.peripherals.GCLK.PCHCTRL[8].modify(.{ .CHEN = 1, .GEN = .GCLK2 });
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
            .MSSEN = 1,
            .CHSIZE = .@"8_BIT",
        });

        // This should give 500kHz SPI as we use a 1MHz clock as the source
        microzig.chip.peripherals.SERCOM1.SPIM.BAUD.write(.{
            .BAUD = 0,
        });
        microzig.chip.peripherals.SERCOM1.SPIM.CTRLA.modify_one("ENABLE", 1);
        while (microzig.chip.peripherals.SERCOM1.SPIM.SYNCBUSY.read().ENABLE != 1) {}

        return .{};
    }

    pub fn send(spi: Spi, byte: u8) void {
        _ = spi;
        microzig.chip.peripherals.SERCOM1.SPIM.DATA.write_raw(byte);
        while (microzig.chip.peripherals.SERCOM1.SPIM.INTFLAG.read().DRE != 1) {}
    }
};

pub const Lcd = struct {
    spi: Spi,
    cs_pin: Pin,

    pub fn init(spi: Spi, cs_pin: Pin) Lcd {
        cs_pin.setDirection(.output);
        return .{ .spi = spi, .cs_pin = cs_pin };
    }

    pub const CommandKind = enum(u8) {
        nop = 0x00,
        software_reset = 0x01,
        memory_write = 0x2c,
    };

    pub const MemoryWrite = struct {
        data: []const [3]u8,
    };

    pub const Command = union(CommandKind) {
        nop: void,
        software_reset: void,
        memory_write: MemoryWrite,
    };

    pub fn send(self: Lcd, command: Command) void {
        self.cs_pin.setState(.low);
        switch (command) {
            .nop => {
                self.spi.send(@intFromEnum(CommandKind.nop));
            },
            .software_reset => {
                self.spi.send(@intFromEnum(CommandKind.software_reset));
                debug.microSleep(5000);
            },
            .memory_write => |v| {
                self.spi.send(@intFromEnum(CommandKind.memory_write));
                self.cs_pin.setState(.high);
                for (v.data) |d| {
                    self.spi.send(d[2]);
                    self.spi.send(d[1]);
                    self.spi.send(d[0]);
                }
                self.cs_pin.setState(.low);
            },
        }
    }
};
