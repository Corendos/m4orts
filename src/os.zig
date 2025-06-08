const std = @import("std");

const microzig = @import("microzig");
const peripherals = microzig.chip.peripherals;

const Context = @import("main.zig").Context;
const Task = @import("main.zig").Task;

const current_task_id_ptr = &@import("main.zig").current_task_id;

pub const Syscall = enum(u8) {
    invalid,
    yield,
    sleep,
};

pub const Result = enum(u32) {
    ok,
    err,
};

pub inline fn yield() void {
    const asm_str = std.fmt.comptimePrint("svc #{d}", .{@intFromEnum(Syscall.yield)});
    asm volatile (asm_str);
}

pub fn sleep(tick: u32) callconv(.c) Result {
    const asm_str = std.fmt.comptimePrint("svc #{d}", .{@intFromEnum(Syscall.sleep)});
    const result = asm volatile (asm_str
        : [ret] "={r0}" (-> Result),
        : [number] "{r0}" (tick),
        : "r0"
    );
    return result;
}

pub fn nakedServiceCallHandler() callconv(.naked) void {
    asm volatile (
        \\ldr r0, [%[current_task_id_ptr]]
        \\push {lr}
        \\bl getTaskFromId
        \\pop {lr}
        \\mrs r1, psp
        \\push {lr}
        \\bl serviceCallHandler
        \\pop {lr}
        \\bx lr
        :
        : [current_task_id_ptr] "r" (current_task_id_ptr),
        : "r0", "r1"
    );
}

export fn serviceCallHandler(task: *Task, stack_pointer: u32) callconv(.c) void {
    const context: *Context = @ptrFromInt(stack_pointer);
    const raw_instruction = @as(*u16, @ptrFromInt(context.pc - 2)).*;
    const syscall: Syscall = @enumFromInt(@as(u8, @truncate(raw_instruction)));
    switch (syscall) {
        .yield => {
            task.state = .ready;
            requestPendSv();
        },
        .sleep => {
            const ticks = context.r0;
            if (ticks > 0) {
                task.state = .sleeping;
                task.sleeping = ticks;
                requestPendSv();
            } else {
                context.r0 = @intFromEnum(Result.ok);
            }
        },
        else => unreachable,
    }

    //std.log.info("Task id {}", .{task.id});
    //const ptr: [*]u32 = @ptrFromInt(stack_pointer);
    //std.log.info(
    //    \\r0: 0x{x:0>8}
    //    \\r1: 0x{x:0>8}
    //    \\r2: 0x{x:0>8}
    //    \\r3: 0x{x:0>8}
    //    \\r12: 0x{x:0>8}
    //    \\lr: 0x{x:0>8}
    //    \\pc: 0x{x:0>8}
    //    \\xpsr: 0x{x:0>8}
    //    \\svc: 0x{x:0>4}
    //, .{
    //    ptr[0],
    //    ptr[1],
    //    ptr[2],
    //    ptr[3],
    //    ptr[4],
    //    ptr[5],
    //    ptr[6],
    //    ptr[7],
    //    @as(*u16, @ptrFromInt(ptr[6] - 2)).*,
    //});
}

pub inline fn requestPendSv() void {
    microzig.chip.peripherals.SystemControl.ICSR.write_raw(1 << 28);
}
