const std = @import("std");

const microzig = @import("microzig");
pub const panic = microzig.panic;

const debug = @import("debug.zig");
const os = @import("os.zig");
const Mutex = os.Mutex;
const Task = os.Task;

pub const std_options = microzig.std_options(.{});
pub const microzig_options: microzig.Options = .{
    .interrupts = .{
        .Reset = .{ .c = microzig.cpu.startup_logic._start },
        .PendSV = .{ .naked = os.pendSvHandler },
        .SysTick = .{ .c = os.sysTickHandler },
        .SVCall = .{ .naked = os.svcCallHandler },
    },
};

comptime {
    _ = microzig.export_startup();
}

pub fn main() !void {
    enableFpu();
    debug.enableDebugCounter();
    debug.configureDebugLed();
    os.init();
    Task.spawn(lowTask, 1);
    Task.spawn(mediumTask, 5);
    Task.spawn(highTask, 10);
    os.start();
}

var test_mutex: Mutex = .{};
var low_has_lock: bool = false;
var med_counter: u32 = 0;
var med_at_high: u32 = 0;
var high_finished: bool = false;

fn lowTask() noreturn {
    const has_lock: *volatile bool = &low_has_lock;
    test_mutex.lock();
    has_lock.* = true;

    // Spin long enough to still hold the lock when mediumTask wakes at tick 10.
    for (0..1_000_000) |_| {
        asm volatile ("nop");
    }

    test_mutex.unlock();
    while (true) {
        os.sleep(1000);
    }
}

fn mediumTask() noreturn {
    const counter: *volatile u32 = &med_counter;
    os.sleep(10); // Let lowTask acquire test_mutex first, then preempt it.
    while (true) {
        counter.* +%= 1;
    }
}

fn highTask() noreturn {
    const has_lock: *volatile bool = &low_has_lock;
    const counter: *volatile u32 = &med_counter;
    const at_high: *volatile u32 = &med_at_high;
    const finished: *volatile bool = &high_finished;

    os.sleep(20); // Wake after mediumTask has preempted lowTask (lowTask is now .ready).
    if (!has_lock.*) @panic("lowTask did not acquire mutex in time");

    counter.* = 0;
    test_mutex.lock(); // Must move .ready lowTask from ready_queues[1] -> ready_queues[10].
    at_high.* = counter.*;
    test_mutex.unlock();
    finished.* = true;

    while (true) {
        os.sleep(1000);
    }
}

fn enableFpu() void {
    microzig.chip.peripherals.SystemControl.CPACR.modify(.{ .CP10 = .FULL, .CP11 = .FULL });
    asm volatile (
        \\dsb
        \\isb
    );
}
