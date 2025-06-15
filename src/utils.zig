const std = @import("std");

extern var microzig_bss_end: u8;

fn getHeapStart() u32 {
    return std.mem.alignForward(u32, @intFromPtr(&microzig_bss_end), 4096);
}
