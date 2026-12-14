const std = @import("std");
const terminal = @import("terminal.zig");

pub fn addition_prompt(t: *terminal.Terminal) !void {
    try t.print("Performing addition!\n", .{});

    try t.print("First Number > ", .{});
    const a = try t.read_line();

    try t.print("Second Number > ", .{});
    const b = try t.read_line();

    const a_int = try std.fmt.parseInt(i16, a, 10);
    const b_int = try std.fmt.parseInt(i16, b, 10);

    try t.print("{d}\n", .{a_int + b_int});
}

pub fn subtraction_prompt(t: *terminal.Terminal) !void {
    try t.print("Performing subtraction!\n", .{});

    try t.print("First Number > ", .{});
    const a = try t.read_line();

    try t.print("Second Number > ", .{});
    const b = try t.read_line();

    const a_int = try std.fmt.parseInt(i16, a, 10);
    const b_int = try std.fmt.parseInt(i16, b, 10);

    try t.print("{d}\n", .{a_int - b_int});
}

pub fn multiplication_prompt(t: *terminal.Terminal) !void {
    try t.print("Performing multiplication!\n", .{});

    try t.print("First Number > ", .{});
    const a = try t.read_line();

    try t.print("Second Number > ", .{});
    const b = try t.read_line();

    const a_int = try std.fmt.parseInt(i16, a, 10);
    const b_int = try std.fmt.parseInt(i16, b, 10);

    try t.print("{d}\n", .{a_int * b_int});
}

pub fn division_prompt(t: *terminal.Terminal) !void {
    try t.print("Performing division!\n", .{});

    try t.print("First Number > ", .{});
    const a = try t.read_line();

    try t.print("Second Number > ", .{});
    const b = try t.read_line();

    const a_int = try std.fmt.parseInt(i16, a, 10);
    const b_int = try std.fmt.parseInt(i16, b, 10);

    try t.print("{d}\n", .{@divFloor(a_int, b_int)});
}
