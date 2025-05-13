const std = @import("std");
const microzig = @import("microzig");

pub const microzig_options: microzig.Options = .{
    .interrupts = .{},
};

fn enable_fpu() void {
    microzig.chip.peripherals.SystemControl.CPACR.modify(.{ .CP10 = .FULL, .CP11 = .FULL });
}

pub fn main() !void {
    enable_fpu();

    while (true) {
        asm volatile ("" ::: "memory");
    }
}
