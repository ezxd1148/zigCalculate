const std = @import("std");
const builtin = @import("builtin");

const Error = error{
    EndOfStream,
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

    try terminal.print("Hello\n", .{});
}
