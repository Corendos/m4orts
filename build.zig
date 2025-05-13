const std = @import("std");
const microzig = @import("microzig");

const MicroBuild = microzig.MicroBuild(.{});

pub fn build(b: *std.Build) void {
    const optimize = b.standardOptimizeOption(.{});

    const mz_dep = b.dependency("microzig", .{});
    const mb = MicroBuild.init(b, mz_dep) orelse return;

    const chip_atsamd51p20: microzig.Target = .{
        .dep = mz_dep,
        .preferred_binary_format = .elf,
        .zig_target = .{
            .cpu_arch = .thumb,
            .cpu_model = .{ .explicit = &std.Target.arm.cpu.cortex_m4 },
            .cpu_features_add = std.Target.arm.featureSet(&.{.vfp4d16sp}),
            .os_tag = .freestanding,
            .abi = .eabihf,
        },
        .chip = .{
            .name = "ATSAMD51P20A",
            .url = "https://www.microchip.com/en-us/product/atsamd51p20a",
            .register_definition = .{
                .atdf = b.path("src/chips/ATSAMD51P20A.atdf"),
            },
            .memory_regions = &.{
                .{ .kind = .flash, .offset = 0x00000000, .length = 1024 * 1024 }, // Embedded Flash
                .{ .kind = .ram, .offset = 0x20000000, .length = 256 * 1024 }, // Embedded SRAM
                .{ .kind = .ram, .offset = 0x47000000, .length = 8 * 1024 }, // Backup SRAM
                .{ .kind = .flash, .offset = 0x00804000, .length = 512 }, // NVM User Row
            },
        },
    };

    const firmware = mb.add_firmware(.{
        .name = "blinky",
        .target = &chip_atsamd51p20,
        .optimize = optimize,
        .root_source_file = b.path("src/main.zig"),
    });

    mb.install_firmware(firmware, .{});
}
