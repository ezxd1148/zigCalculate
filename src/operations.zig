const std = @import("std");
const terminal = @import("terminal.zig");
const Math = std.math;

pub fn addition_prompt(t: *terminal.Terminal) !void {
    try t.print("Performing addition!\n", .{});

    try t.print("First Number > ", .{});
    const a = try t.read_line();

    try t.print("Second Number > ", .{});
    const b = try t.read_line();

    const a_int = try std.fmt.parseFloat(f32, a);
    const b_int = try std.fmt.parseFloat(f32, b);

    try t.print("{d}\n", .{a_int + b_int});
}

pub fn subtraction_prompt(t: *terminal.Terminal) !void {
    try t.print("Performing subtraction!\n", .{});

    try t.print("First Number > ", .{});
    const a = try t.read_line();

    try t.print("Second Number > ", .{});
    const b = try t.read_line();

    const a_int = try std.fmt.parseFloat(f32, a);
    const b_int = try std.fmt.parseFloat(f32, b);

    try t.print("{d}\n", .{a_int - b_int});
}

pub fn multiplication_prompt(t: *terminal.Terminal) !void {
    try t.print("Performing multiplication!\n", .{});

    try t.print("First Number > ", .{});
    const a = try t.read_line();

    try t.print("Second Number > ", .{});
    const b = try t.read_line();

    const a_int = try std.fmt.parseFloat(f32, a);
    const b_int = try std.fmt.parseFloat(f32, b);

    try t.print("{d}\n", .{a_int * b_int});
}

pub fn division_prompt(t: *terminal.Terminal) !void {
    try t.print("Performing division!\n", .{});

    try t.print("First Number > ", .{});
    const a = try t.read_line();

    try t.print("Second Number > ", .{});
    const b = try t.read_line();

    const a_int = try std.fmt.parseFloat(f32, a);
    const b_int = try std.fmt.parseFloat(f32, b);

    // const product_div = try Math.divTrunc(f32, a_int, b_int);

    try t.print("{d}\n", .{a_int / b_int});
}
