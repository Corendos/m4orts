const std = @import("std");
const microzig = @import("microzig");
const uart = @import("uart.zig");

extern var microzig_bss_end: u8;

fn getHeapStart() u32 {
    return std.mem.alignForward(u32, @intFromPtr(&microzig_bss_end), 4096);
}

fn log(
    comptime message_level: std.log.Level,
    comptime scope: @Type(.enum_literal),
    comptime format: []const u8,
    args: anytype,
) void {
    const level_txt = comptime message_level.asText();
    const prefix2 = if (scope == .default) ": " else "(" ++ @tagName(scope) ++ "): ";
    var bw = std.io.BufferedWriter(256, uart.SimpleUartWriter){ .unbuffered_writer = .{} };
    const writer = bw.writer();

    writer.print(level_txt ++ prefix2 ++ format ++ "\n", args) catch return;
    bw.flush() catch return;
}

pub fn serviceCallHandler() callconv(.c) void {
    @panic("svc");
    //const lr = asm volatile (
    //    \\mov %[result], lr
    //    : [result] "=r" (-> u32),
    //);
    //std.log.info("lr: 0x{x:0>8}", .{lr});
    ////const sp = asm (""
    ////    : [argc] "={sp}" (-> u32),
    ////);
    ////std.log.info("sp is 0x{x:0>8}", .{sp});
    //std.log.info("Hello from svc handler !", .{});
}

pub fn pickNextTask() callconv(.c) void {
    //std.log.info("Selecting next task!", .{});
    if (current_task == null) {
        const first_task = @as(*Task, @fieldParentPtr("node", task_list.?));
        current_task = first_task;

        //std.log.info("stack_pointer: 0x{x:0>8}", .{first_task.stack_pointer});
        //setProcessSP(task.stack_pointer);
        //asm volatile (
        //    \\ldr lr, =0xFFFFFFFD
        //    \\bx lr
        //);
    } else {
        const next_task = @as(*Task, @fieldParentPtr("node", current_task.?.node.next.?));
        current_task = next_task;
        //std.log.info("stack_pointer: 0x{x:0>8}", .{next_task.stack_pointer});
        //setProcessSP(next_task.stack_pointer);
        //asm volatile (
        //    \\ldr lr, =0xFFFFFFFD
        //    \\bx lr
        //);
    }
}

pub fn debugTaskPtr(val: u32) callconv(.c) void {
    std.log.info("val: 0x{x:0>8}", .{val});
}

pub fn debugSp(val: u32) callconv(.c) void {
    const ptr: *[8]u32 = @ptrFromInt(val);
    std.log.info("val: {x:0>8}", .{ptr.*});
}

comptime {
    @export(&pickNextTask, .{ .name = "pickNextTask" });
    @export(&debugTaskPtr, .{ .name = "debugTaskPtr" });
    @export(&debugSp, .{ .name = "debugSp" });
}

pub fn pendSvHandler() callconv(.naked) void {
    asm volatile (
        \\ldr r1, [%[current_task]]
        \\cbz r1, skip_save
        \\mrs r0, psp
        \\stmdb r0!, {r4-r11}
        \\str r0, [r1]
        \\skip_save:
        \\bl pickNextTask
        \\ldr r1, [%[current_task]]
        \\ldr r0, [r1]
        \\ldmia r0!, {r4-r11}
        \\msr psp, r0
        \\ldr lr, =0xFFFFFFFD
        \\bx lr
        :
        : [current_task] "r" (&current_task),
        : "r0", "r1"
    );
}

pub fn task1Main() callconv(.c) void {
    while (true) {
        std.log.info("Hello from task1!", .{});
        microzig.chip.peripherals.SystemControl.ICSR.write_raw(1 << 28);
    }
}

pub fn task2Main() callconv(.c) void {
    while (true) {
        std.log.info("Hello from task2!", .{});
        microzig.chip.peripherals.SystemControl.ICSR.write_raw(1 << 28);
    }
}

pub fn customHandler() callconv(.c) void {
    const psp = asm volatile ("mrs %[res], psp"
        : [res] "=r" (-> u32),
    );
    const ufsr = microzig.chip.peripherals.SystemControl.CFSR.read();
    const hfsr = microzig.chip.peripherals.SystemControl.HFSR.read();
    const mmfar = microzig.chip.peripherals.SystemControl.MMFAR.read();
    std.log.err("hfsr: {any}", .{hfsr});
    std.log.err("ufsr: {any}", .{ufsr});
    std.log.err("mmfar: 0x{x:0>8}", .{mmfar.ADDRESS});
    std.log.err("psp: 0x{x:0>8}", .{psp});
    @panic("HardFault");
}

pub const microzig_options: microzig.Options = .{
    .interrupts = .{
        .HardFault = microzig.interrupt.Handler{ .c = customHandler },
        .SVCall = microzig.interrupt.Handler{ .c = serviceCallHandler },
        .PendSV = microzig.interrupt.Handler{ .naked = pendSvHandler },
        .SERCOM0_SERCOM0_0 = microzig.interrupt.Handler{ .c = uart.uartInterruptHandler },
        .SERCOM0_SERCOM0_1 = microzig.interrupt.Handler{ .c = uart.uartInterruptHandler },
        .SERCOM0_SERCOM0_2 = microzig.interrupt.Handler{ .c = uart.uartInterruptHandler },
        .SERCOM0_SERCOM0_OTHER = microzig.interrupt.Handler{ .c = uart.uartInterruptHandler },
    },
    .log_level = .info,
    .logFn = log,
};

fn enableFpu() void {
    microzig.chip.peripherals.SystemControl.CPACR.modify(.{ .CP10 = .FULL, .CP11 = .FULL });
}

fn enableDebugLed() void {
    microzig.chip.peripherals.PORT.GROUP[1].OUTSET.write(.{ .OUTSET = 0b00000000_00000000_00000000_00000010 });
}

fn disableDebugLed() void {
    microzig.chip.peripherals.PORT.GROUP[1].OUTCLR.write(.{ .OUTCLR = 0b00000000_00000000_00000000_00000010 });
}

inline fn setProcessSP(sp: u32) void {
    asm volatile (
        \\msr psp, %[sp]
        :
        : [sp] "r" (sp),
    );
}

fn configureClocks() void {
    enableDebugLed();

    // Temporarily put GCLK0 on internal oscillator
    microzig.chip.peripherals.GCLK.GENCTRL[0].modify(.{ .SRC = .OSCULP32K });
    while (true) {
        const value = microzig.chip.peripherals.GCLK.SYNCBUSY.read().GENCTRL;
        if (@intFromEnum(value) & @intFromEnum(microzig.chip.types.peripherals.GCLK.GCLK_SYNCBUSY__GENCTRL.GCLK0) == 0) break;
    }

    // Configure GCLK1 to run at 1MHz to source DPLL1
    microzig.chip.peripherals.GCLK.GENCTRL[1].modify(.{ .SRC = .DFLL, .DIVSEL = .DIV1, .DIV = 48, .GENEN = 1 });
    while (true) {
        const value = microzig.chip.peripherals.GCLK.SYNCBUSY.read().GENCTRL;
        if (@intFromEnum(value) & @intFromEnum(microzig.chip.types.peripherals.GCLK.GCLK_SYNCBUSY__GENCTRL.GCLK1) == 0) break;
    }
    microzig.chip.peripherals.GCLK.PCHCTRL[1].modify(.{ .GEN = .GCLK1, .CHEN = 1 });
    while (microzig.chip.peripherals.GCLK.PCHCTRL[1].read().CHEN == 0) {}

    // Configure DPLL1 to run at 120MHz from a 1MHz source
    // Enable DPLL1 and wait for it to be ready
    microzig.chip.peripherals.OSCCTRL.DPLL[0].DPLLCTRLB.write(.{
        .FILTER = .FILTER1,
        .WUF = 0,
        .REFCLK = .GCLK,
        .LTIME = .DEFAULT,
        .LBYPASS = 0,
        .DCOFILTER = .FILTER1,
        .DCOEN = 0,
        .DIV = 0,
    });
    microzig.chip.peripherals.OSCCTRL.DPLL[0].DPLLRATIO.write(.{ .LDR = 120, .LDRFRAC = 0 });
    while (microzig.chip.peripherals.OSCCTRL.DPLL[0].DPLLSYNCBUSY.read().DPLLRATIO != 0) {}

    microzig.chip.peripherals.OSCCTRL.DPLL[0].DPLLCTRLA.write(.{
        .ENABLE = 1,
        .RUNSTDBY = 0,
        .ONDEMAND = 0,
    });
    while (microzig.chip.peripherals.OSCCTRL.DPLL[0].DPLLSYNCBUSY.read().ENABLE != 0) {}
    while (microzig.chip.peripherals.OSCCTRL.DPLL[0].DPLLSTATUS.read().CLKRDY == 0) {}
    disableDebugLed();

    //while (microzig.chip.peripherals.OSCCTRL.DPLL[0].DPLLSTATUS.read().LOCK != 1) {}

    // Configure GCLK2 to run at 48MHz to source UART
    microzig.chip.peripherals.GCLK.GENCTRL[2].modify(.{ .SRC = .DFLL, .GENEN = 1 });
    while (true) {
        const value = microzig.chip.peripherals.GCLK.SYNCBUSY.read().GENCTRL;
        if (@intFromEnum(value) & @intFromEnum(microzig.chip.types.peripherals.GCLK.GCLK_SYNCBUSY__GENCTRL.GCLK2) == 0) break;
    }
    microzig.chip.peripherals.GCLK.PCHCTRL[7].modify(.{ .GEN = .GCLK2, .CHEN = 1 });
    while (microzig.chip.peripherals.GCLK.PCHCTRL[7].read().CHEN != 1) {}

    // Restore GCLK0 to run on DPLL output
    microzig.chip.peripherals.GCLK.GENCTRL[0].modify(.{ .SRC = .DPLL0 });
    while (true) {
        const value = microzig.chip.peripherals.GCLK.SYNCBUSY.read().GENCTRL;
        if (@intFromEnum(value) & @intFromEnum(microzig.chip.types.peripherals.GCLK.GCLK_SYNCBUSY__GENCTRL.GCLK0) == 0) break;
    }
}

pub const TaskState = enum(u8) {
    running,
    sleeping,
    ready,
};

pub const Task = extern struct {
    pub const Node = extern struct {
        prev: ?*Node = null,
        next: ?*Node = null,
    };
    stack_pointer: u32,
    state: TaskState = .ready,
    node: Node = .{},
};

var task_list: ?*Task.Node = null;
var current_task: ?*Task = null;

comptime {
    @export(&current_task, .{ .name = "current_task" });
}

const FPCCR: *volatile microzig.mmio.Mmio(packed struct(u32) { raw: u32 }) = @ptrFromInt(0xE000EF34);

pub fn main() !void {
    enableFpu();
    microzig.chip.peripherals.PORT.GROUP[1].DIRSET.write(.{ .DIRSET = 0b00000000_00000000_00000000_00000010 });
    configureClocks();
    uart.configure();

    std.log.info("FPCCR: 0x{x:0>8}", .{FPCCR.read().raw});
    const control = asm volatile ("mrs %[result], CONTROL"
        : [result] "=r" (-> u32),
    );
    std.log.info("CONTROL: 0x{x:0>8}", .{control});

    //const new_sp = 0x20030000;
    //switchToProcessStack();
    //asm volatile (
    //    \\mov sp, %[new_sp]
    //    \\b userSpace
    //    :
    //    : [new_sp] "r" (new_sp),
    //      //[init] "m" (userSpace),
    //);

    //const base_ram_address = 0x0000_4000;
    //const count = 16;

    //for (0..count) |offset| {
    //    const address = base_ram_address + offset * @sizeOf(u32);
    //    const value = @as(*allowzero const u32, @ptrFromInt(address)).*;
    //    const b1: u8 = @intCast((value & 0xFF) >> 0);
    //    const b2: u8 = @intCast((value & 0xFF00) >> 8);
    //    const b3: u8 = @intCast((value & 0xFF0000) >> 16);
    //    const b4: u8 = @intCast((value & 0xFF000000) >> 24);
    //    std.log.info("0x{x:0>8}: 0x{x:0>8} | {c}{c}{c}{c} |", .{
    //        address,
    //        value,
    //        if (std.ascii.isPrint(b1)) b1 else '.',
    //        if (std.ascii.isPrint(b2)) b2 else '.',
    //        if (std.ascii.isPrint(b3)) b3 else '.',
    //        if (std.ascii.isPrint(b4)) b4 else '.',
    //    });
    //}

    //std.log.info("microzig_bss_end: 0x{x:0>8}", .{@intFromPtr(&microzig_bss_end)});
    //const heap_start = getHeapStart();
    //std.log.info("heap_start: 0x{x:0>8}", .{heap_start});
    //const heap_size = 64 * 1024;
    //const heap = b: {
    //    const ptr: [*]u8 = @ptrFromInt(heap_start);
    //    break :b ptr[0..heap_size];
    //};
    //@memset(heap, 0);
    //var arena_state = std.heap.FixedBufferAllocator.init(heap);
    //const arena = arena_state.allocator();

    //const data = try arena.alloc(u8, 256);
    //std.log.info("data: {d}", .{data});

    const stack_size = 4096;

    // Prepare task1
    const task1_base = 0x2003_0000;
    const task1_sp = task1_base + stack_size - 0x40;
    {
        const ptr: *[16]u32 = @ptrFromInt(task1_sp);
        ptr[15] = 0x01000000; // XPSR
        ptr[14] = @intCast(@intFromPtr(&task1Main)); // PC
        ptr[13] = 0xFFFF_FFFD; // LR
        ptr[12] = 0; // R12
        ptr[11] = 0; // R3
        ptr[10] = 0; // R2
        ptr[9] = 0; // R1
        ptr[8] = 0; // R0

        ptr[7] = 0; // R11
        ptr[6] = 0; // R10
        ptr[5] = 0; // R9
        ptr[4] = 0; // R8
        ptr[3] = 0; // R7
        ptr[2] = 0; // R6
        ptr[1] = 0; // R5
        ptr[0] = 0; // R4
    }
    const task1: *Task = @ptrFromInt(task1_base);
    task1.* = .{
        .stack_pointer = task1_sp,
        .state = .ready,
    };

    // Prepare task2
    const task2_base = 0x2003_2000;
    const task2_sp = task2_base + stack_size - 0x40;
    {
        const ptr: *[16]u32 = @ptrFromInt(task2_sp);
        ptr[15] = 0x01000000; // XPSR
        ptr[14] = @intCast(@intFromPtr(&task2Main)); // PC
        ptr[13] = 0xFFFF_FFFD; // LR
        ptr[12] = 0; // R12
        ptr[11] = 0; // R3
        ptr[10] = 0; // R2
        ptr[9] = 0; // R1
        ptr[8] = 0; // R0

        ptr[7] = 0; // R11
        ptr[6] = 0; // R10
        ptr[5] = 0; // R9
        ptr[4] = 0; // R8
        ptr[3] = 0; // R7
        ptr[2] = 0; // R6
        ptr[1] = 0; // R5
        ptr[0] = 0; // R4
    }
    const task2: *Task = @ptrFromInt(task2_base);
    task2.* = .{
        .stack_pointer = task2_sp,
        .state = .ready,
    };

    task1.node.next = &task2.node;
    task2.node.prev = &task1.node;

    task2.node.next = &task1.node;
    task1.node.prev = &task2.node;

    task_list = &task1.node;

    setProcessSP(0);
    microzig.chip.peripherals.SystemControl.ICSR.write_raw(1 << 28);

    @panic("uh oh");
}
