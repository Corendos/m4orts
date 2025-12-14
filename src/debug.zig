const microzig = @import("microzig");

pub fn enableDebugLed() void {
    microzig.chip.peripherals.PORT.GROUP[1].OUTSET.write(.{ .OUTSET = 0b00000000_00000000_00000000_00000010 });
}

pub fn disableDebugLed() void {
    microzig.chip.peripherals.PORT.GROUP[1].OUTCLR.write(.{ .OUTCLR = 0b00000000_00000000_00000000_00000010 });
}

pub fn toggleDebugLed() void {
    microzig.chip.peripherals.PORT.GROUP[1].OUTTGL.write(.{ .OUTTGL = 0b00000000_00000000_00000000_00000010 });
}

pub fn configureDebugLed() void {
    microzig.chip.peripherals.PORT.GROUP[1].DIRSET.write(.{ .DIRSET = 0b00000000_00000000_00000000_00000010 });
}
