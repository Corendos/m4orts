const std = @import("std");

const microzig = @import("microzig");

const MicroBuild = microzig.MicroBuild(.{});

pub fn build(b: *std.Build) !void {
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
                //.zig = b.path("src/chip.zig"),
                .atdf = b.path("src/chips/ATSAMD51P20A.atdf"),
            },
            .memory_regions = &.{
                .{ .tag = .flash, .offset = 0x00004000, .length = 1024 * 1024, .access = .rwx }, // Embedded Flash
                .{ .tag = .ram, .offset = 0x20000000, .length = 256 * 1024, .access = .rwx }, // Embedded SRAM
                .{ .tag = .ram, .offset = 0x47000000, .length = 8 * 1024, .access = .rwx }, // Backup SRAM
                .{ .tag = .flash, .offset = 0x00804000, .length = 512, .access = .rwx }, // NVM User Row
            },
        },
        //.hal = .{
        //    .root_source_file = b.path("src/hal.zig"),
        //},
    };

    const firmware = mb.add_firmware(.{
        .name = "blinky",
        .target = &chip_atsamd51p20,
        .optimize = optimize,
        .root_source_file = b.path("src/main.zig"),
    });
    const install_firmware_step = mb.add_install_firmware(firmware, .{ .format = .{ .uf2 = .SAMD51 } });

    mb.install_firmware(firmware, .{});

    //const install_uf2_step = mb.add_install_firmware(firmware, .{ .format = .{ .uf2 = .SAMD51 } });

    const cp_artifact_step = b.addSystemCommand(&.{
        "cp",
        b.getInstallPath(install_firmware_step.dir, install_firmware_step.dest_rel_path),
        "/media/corendos/GCM4BOOT/",
    });
    cp_artifact_step.step.dependOn(&install_firmware_step.step);

    const upload_step = b.step("upload", "Upload artifact to the board");
    upload_step.dependOn(&cp_artifact_step.step);
    upload_step.dependOn(b.getInstallStep());
}
