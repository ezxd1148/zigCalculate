const std = @import("std");
const builtin = @import("builtin");

const Error = error{
    UnexpectedCharacter,
};

pub const Token = union(enum) {
    number: f64,
    plus, // +
    minus, // -
    star, // *
    slash, // /
    lparen, // opening of bracket
    rparen, // closing of bracket
    eof, // end of equation
};

pub const Tokenizer = struct {
    src: []const u8,
    pos: usize = 0, //starts at the very left

    pub fn next(self: *Tokenizer) !Token {
        while (self.pos < self.src.len and std.ascii.isWhitespace(self.src[self.pos])) {
            self.pos += 1; // basically just skips whitespace while
        }

        if (self.pos >= self.src.len) {
            return .eof; // tiger style in action, but this basically check if the eq has reached its end
        }

        const c = self.src[self.pos];
        while (std.ascii.isDigit(c) or c == '.') {
            const start = self.pos;
            while (self.pos < self.src.len and (std.ascii.isDigit(self.src[self.pos]) or self.src[self.pos] == '.')) {
                // we skip if its a digit and not what we put inside token struct
                // this is so that a digit like 3.14 is actually seen as 3.14
                self.pos += 1;
            }
            const val = try std.fmt.parseFloat(f64, self.src[start..self.pos]);
            return Token{ .number = val };
        }

        // if its not a digit compare c against all weve set
        self.pos += 1;
        return switch (c) {
            '+' => .plus,
            '-' => .minus,
            '*' => .star,
            '/' => .slash,
            '(' => .lparen,
            ')' => .rparen,
            else => Error.UnexpectedCharacter,
        };
    }
};
