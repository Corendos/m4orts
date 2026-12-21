const std = @import("std");

const microzig = @import("microzig");

const config = @import("config.zig");
const hal = @import("hal.zig");

const PB01 = hal.Pin.init(.b, 1);

pub fn enableDebugLed() void {
    PB01.setState(.high);
}

pub fn disableDebugLed() void {
    PB01.setState(.low);
}

pub fn toggleDebugLed() void {
    microzig.chip.peripherals.PORT.GROUP[1].OUTTGL.write(.{ .OUTTGL = 0b00000000_00000000_00000000_00000010 });
}

pub fn configureDebugLed() void {
    PB01.setDirection(.output);
}

pub fn microSleep(us: u32) void {
    @setRuntimeSafety(false);
    const i: u32 = us * 1000 / (std.time.ns_per_s / config.clock_frequency);
    asm volatile (
        \\0:
        \\cbz r0, 1f
        \\sub r0, r0, #1
        \\b 0b
        \\1:
        :
        : [cycle] "{r0}" (i),
        : .{});
}

pub fn enableDebugCounter() void {
    microzig.chip.peripherals.CoreDebug.DEMCR.write_raw(1 << 24);
    microzig.chip.peripherals.DWT.CYCCNT = 0;
    microzig.chip.peripherals.DWT.CTRL.raw |= 1;
}

fn readRegister(comptime register: []const u8) u32 {
    return asm volatile ("mrs %[ret], " ++ register
        : [ret] "=r" (-> u32),
    );
}
