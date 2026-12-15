const std = @import("std");
const builtin = @import("builtin");
const terminal = @import("terminal.zig");
const operations = @import("operations.zig");
const parser = @import("parser.zig");

// in case anyone wondering, I am using tiger style from tigerbeetle git repo coding style. its just a style nun much

const welcome_message = "\n" ++
    "Welcome to my Zig Calculator!\n\n" ++
    "This program will take your input, and you decide whether to add, subtract, multiply or divide!\n\n" ++
    "What do you want to do?\n" ++
    "1. Addition\n" ++
    "2. Subtraction\n" ++
    "3. Multiplication\n" ++
    "4. Division\n" ++
    "5. Mathematical Equation\n" ++
    "q. Quit\n\n";

const Error = error{
    InvalidOperation,
};

const operation = enum {
    addition,
    subtraction,
    multiplication,
    division,
    matheq,
    end,
};

fn clear_screen(t: *terminal.Terminal) !void {
    // ansi code on top
    try t.print("\x1b[2J\x1b[H", .{});
}

pub fn main(init: std.process.Init) !void {
    const arena = init.arena;
    const allocator = arena.allocator();
    const io = init.io;

    var stdin_buf: [4096]u8 = undefined;
    var stdout_buf: [4096]u8 = undefined;

    var stdin_reader = std.Io.File.stdin().reader(io, &stdin_buf);
    var stdout_writer = std.Io.File.stdout().writer(io, &stdout_buf);

    var t: terminal.Terminal = .{
        .allocator = allocator,
        .reader = &stdin_reader.interface,
        .writer = &stdout_writer.interface,
    };

    while (true) {
        try clear_screen(&t);
        try t.print("{s}", .{welcome_message}); // print welcome message set above

        // ask for user input
        try t.print("> ", .{});
        const line = try t.read_line();

        if (std.mem.eql(u8, line, "")) {
            // restart the loop
            continue;
        }

        const user_operation: operation = blk: {
            switch (line[0]) {
                '1' => break :blk .addition,
                '2' => break :blk .subtraction,
                '3' => break :blk .multiplication,
                '4' => break :blk .division,
                '5' => break :blk .matheq,
                'q' => break :blk .end,
                else => return Error.InvalidOperation,
            }
        };

        (switch (user_operation) {
            .addition => operations.addition_prompt(&t),
            .subtraction => operations.subtraction_prompt(&t),
            .multiplication => operations.multiplication_prompt(&t),
            .division => operations.division_prompt(&t),
            .matheq => operations.mathematical_equation(&t),
            .end => break,
        }) catch |err| switch (err) {
            operations.Error.InvalidInteger => {
                try t.print("Enter a valid number!\n", .{});
            },
            else => {
                try t.print("Unknown error: {}\n", .{err});
            },
        };

        _ = try t.read_line();
    }
}
