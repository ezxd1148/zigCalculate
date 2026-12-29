const std = @import("std");
const terminal = @import("terminal.zig");
const tokenizer = @import("tokenizer.zig");
const parser = @import("parser.zig");
const Math = std.math;

pub const Error = error{
    UnexpectedTrailingTokens,
    InvalidInteger,
};

pub fn addition_prompt(term: *terminal.Terminal) !f64 {
    try term.print("Performing addition!\n", .{});

    try term.print("First Number > ", .{});
    const a = try term.read_line();

    try term.print("Second Number > ", .{});
    const b = try term.read_line();

    const a_int = std.fmt.parseFloat(f64, a) catch |err| {
        std.debug.print("Not a valid number! ({s}): {}\n", .{ a, err });
        return Error.InvalidInteger;
    };
    const b_int = std.fmt.parseFloat(f64, b) catch |err| {
        std.debug.print("Not a valid number! ({s}): {}\n", .{ b, err });
        return Error.InvalidInteger;
    };

    // try term.print("{d}\n", .{a_int + b_int});

    return a_int + b_int;
}

pub fn subtraction_prompt(term: *terminal.Terminal) !f64 {
    try term.print("Performing subtraction!\n", .{});

    try term.print("First Number > ", .{});
    const a = try term.read_line();

    try term.print("Second Number > ", .{});
    const b = try term.read_line();

    const a_int = std.fmt.parseFloat(f64, a) catch |err| {
        std.debug.print("Not a valid number! ({s}): {}\n", .{ a, err });
        return Error.InvalidInteger;
    };
    const b_int = std.fmt.parseFloat(f64, b) catch |err| {
        std.debug.print("Not a valid number! ({s}): {}\n", .{ b, err });
        return Error.InvalidInteger;
    };

    // try term.print("{d}\n", .{a_int - b_int});

    return a_int - b_int;
}

pub fn multiplication_prompt(term: *terminal.Terminal) !f64 {
    try term.print("Performing multiplication!\n", .{});

    try term.print("First Number > ", .{});
    const a = try term.read_line();

    try term.print("Second Number > ", .{});
    const b = try term.read_line();

    const a_int = std.fmt.parseFloat(f64, a) catch |err| {
        std.debug.print("Not a valid number! ({s}): {}\n", .{ a, err });
        return Error.InvalidInteger;
    };
    const b_int = std.fmt.parseFloat(f64, b) catch |err| {
        std.debug.print("Not a valid number! ({s}): {}\n", .{ b, err });
        return Error.InvalidInteger;
    };

    // try term.print("{d}\n", .{a_int * b_int});

    return a_int * b_int;
}

pub fn division_prompt(term: *terminal.Terminal) !f64 {
    try term.print("Performing division!\n", .{});

    try term.print("First Number > ", .{});
    const a = try term.read_line();

    try term.print("Second Number > ", .{});
    const b = try term.read_line();

    const a_int = std.fmt.parseFloat(f64, a) catch |err| {
        std.debug.print("Not a valid number! ({s}): {}\n", .{ a, err });
        return Error.InvalidInteger;
    };
    const b_int = std.fmt.parseFloat(f64, b) catch |err| {
        std.debug.print("Not a valid number! ({s}): {}\n", .{ b, err });
        return Error.InvalidInteger;
    };

    // const product_div = try Math.divTrunc(f64, a_int, b_int);

    // try term.print("{d}\n", .{a_int / b_int});

    return a_int / b_int;
}

pub fn mathematical_equation(term: *terminal.Terminal) !f64 {
    try term.print("Solving Mathematical Equation!\n", .{});

    try term.print("Equation > ", .{});
    const line = try term.read_line();

    var t = tokenizer.Tokenizer{ .src = line };
    var p = try parser.Parser.init(&t);

    const result = try p.parseExpr();
    if (p.current != .eof) {
        return Error.UnexpectedTrailingTokens;
    }

    // try term.print("{s} = {d}\n", .{ line, result });

    return result;
}
