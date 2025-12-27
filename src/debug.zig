const microzig = @import("microzig");
const hal = microzig.hal;

const PB01 = hal.Pin.init(.b, 1);

pub fn enableDebugLed() void {
    PB01.setState(.high);
    //microzig.chip.peripherals.PORT.GROUP[1].OUTSET.write(.{ .OUTSET = 0b00000000_00000000_00000000_00000010 });
}

pub fn disableDebugLed() void {
    PB01.setState(.low);
    //microzig.chip.peripherals.PORT.GROUP[1].OUTCLR.write(.{ .OUTCLR = 0b00000000_00000000_00000000_00000010 });
}

pub fn toggleDebugLed() void {
    microzig.chip.peripherals.PORT.GROUP[1].OUTTGL.write(.{ .OUTTGL = 0b00000000_00000000_00000000_00000010 });
}

pub fn configureDebugLed() void {
    PB01.setDirection(.output);
    //microzig.chip.peripherals.PORT.GROUP[1].DIRSET.write(.{ .DIRSET = 0b00000000_00000000_00000000_00000010 });
}
