const std = @import("std");
const builtin = @import("builtin");

// in case anyone wondering, I am using tiger style from tigerbeetle git repo coding style. its just a style nun much

const welcome_message = "\n" ++
    "Welcome to my Zig Calculator!\n\n" ++
    "This program will take your input, and you decide whether to add, subtract, multiply or divide!\n\n" ++
    "What do you want to do?\n" ++
    "1. Addition\n" ++
    "2. Subtraction\n" ++
    "3. Multiplication\n" ++
    "4. Division\n";

const Error = error{
    EndOfStream,
    InvalidOperation,
};

const Terminal = struct {
    allocator: std.mem.Allocator,
    reader: *std.Io.Reader,
    writer: *std.Io.Writer,

    pub fn read_line(self: *Terminal) ![]u8 {
        const line = try self.reader.takeDelimiter('\n') orelse
            return Error.EndOfStream;
        return self.allocator.dupe(u8, std.mem.trim(u8, line, " \t\r")); // trim whitespaces and \t\r
    }

    pub fn print(self: *Terminal, comptime fmt: []const u8, args: anytype) !void {
        try self.writer.print(fmt, args);
        try self.writer.flush();
    }
};

const operation = enum {
    addition,
    subtraction,
    multiplication,
    division,
};

pub fn main(init: std.process.Init) !void {
    const arena = init.arena;
    const allocator = arena.allocator();
    const io = init.io;

    var stdin_buf: [4096]u8 = undefined;
    var stdout_buf: [4096]u8 = undefined;

    var stdin_reader = std.Io.File.stdin().reader(io, &stdin_buf);
    var stdout_writer = std.Io.File.stdout().writer(io, &stdout_buf);

    var terminal: Terminal = .{
        .allocator = allocator,
        .reader = &stdin_reader.interface,
        .writer = &stdout_writer.interface,
    };

    try terminal.print("{s}", .{welcome_message}); // print welcome message set above

    // ask for user input
    try terminal.print("> ", .{});
    const line = try terminal.read_line();

    const user_operation: operation = blk: {
        if (std.mem.eql(u8, line, "1")) {
            break :blk .addition;
        }
        if (std.mem.eql(u8, line, "2")) {
            break :blk .subtraction;
        }
        if (std.mem.eql(u8, line, "3")) {
            break :blk .multiplication;
        }
        if (std.mem.eql(u8, line, "4")) {
            break :blk .division;
        }
        return Error.InvalidOperation;
    };

    try switch (user_operation) {
        .addition => addition_prompt(&terminal),
        .subtraction => subtraction_prompt(&terminal),
        .multiplication => multiplication_prompt(&terminal),
        .division => division_prompt(&terminal),
    };
}

fn addition_prompt(terminal: *Terminal) !void {
    try terminal.print("Performing addition!\n", .{});

    try terminal.print("First Number > ", .{});
    const a = try terminal.read_line();

    try terminal.print("Second Number > ", .{});
    const b = try terminal.read_line();

    const a_int = try std.fmt.parseInt(i16, a, 10);
    const b_int = try std.fmt.parseInt(i16, b, 10);

    try terminal.print("{d}\n", .{a_int + b_int});
}

fn subtraction_prompt(terminal: *Terminal) !void {
    try terminal.print("Performing subtraction!\n", .{});

    try terminal.print("First Number > ", .{});
    const a = try terminal.read_line();

    try terminal.print("Second Number > ", .{});
    const b = try terminal.read_line();

    const a_int = try std.fmt.parseInt(i16, a, 10);
    const b_int = try std.fmt.parseInt(i16, b, 10);

    try terminal.print("{d}\n", .{a_int - b_int});
}

fn multiplication_prompt(terminal: *Terminal) !void {
    try terminal.print("Performing multiplication!\n", .{});

    try terminal.print("First Number > ", .{});
    const a = try terminal.read_line();

    try terminal.print("Second Number > ", .{});
    const b = try terminal.read_line();

    const a_int = try std.fmt.parseInt(i16, a, 10);
    const b_int = try std.fmt.parseInt(i16, b, 10);

    try terminal.print("{d}\n", .{a_int * b_int});
}

fn division_prompt(terminal: *Terminal) !void {
    try terminal.print("Performing division!\n", .{});

    try terminal.print("First Number > ", .{});
    const a = try terminal.read_line();

    try terminal.print("Second Number > ", .{});
    const b = try terminal.read_line();

    const a_int = try std.fmt.parseInt(i16, a, 10);
    const b_int = try std.fmt.parseInt(i16, b, 10);

    try terminal.print("{d}\n", .{@divFloor(a_int, b_int)});
}
