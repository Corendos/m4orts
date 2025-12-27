const microzig = @import("microzig");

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
