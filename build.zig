const std = @import("std");
const microzig = @import("microzig");

const MicroBuild = microzig.MicroBuild(.{
    .stm32 = true,
});

pub fn build(b: *std.Build) void {
    const mz_dep = b.dependency("microzig", .{});
    const mb = MicroBuild.init(b, mz_dep) orelse return;

    var target = mb.ports.stm32.chips.STM32L476RG;
    target.chip.register_definition = .{
        .zig = b.path("src/chip/stm32l476.zig")
    };

    const firmware = mb.add_firmware(.{
        .name = "myprogram",
        .target = target,
        .optimize = .ReleaseSmall,
        .root_source_file = b.path("src/main.zig"),
    });

    mb.install_firmware(firmware, .{ .format = .elf });
    const outfile = b.addInstallFile(firmware.get_emitted_elf(), "firmware/flash.elf");
    outfile.step.dependOn(&firmware.artifact.step);

    const flash = b.addSystemCommand(&.{
        "STM32_Programmer_CLI",
        "--connect", "port=SWD",
        "--download",
    });
    flash.step.dependOn(&firmware.artifact.step);
    flash.step.dependOn(&outfile.step);
    
    flash.addArg(b.getInstallPath(outfile.dir, outfile.dest_rel_path));

    b.step("flash", "Build + flash via ST-LINK").dependOn(&flash.step);
}
