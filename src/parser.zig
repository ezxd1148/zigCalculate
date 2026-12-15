const std = @import("std");
const t = @import("tokenizer.zig");

const Error = error{
    DivisionByZero,
    MismatchedParentheses,
    UnexpectedToken,
};

pub const Parser = struct {
    tokenizer: *t.Tokenizer,
    current: t.Token,

    pub fn init(tokenizer: *t.Tokenizer) !Parser {
        return .{
            .tokenizer = tokenizer,
            .current = try tokenizer.next(),
        };
    }

    fn advance(self: *Parser) !void {
        self.current = try self.tokenizer.next();
    }

    // plus and minus which is the lowest precedence
    pub fn parseExpr(self: *Parser) anyerror!f64 {
        var result = try self.parseTerm();

        while (self.current == .plus or self.current == .minus) {
            const op = self.current;
            try self.advance();
            const rhs = try self.parseTerm();
            result = if (op == .plus) result + rhs else result - rhs;
        }

        return result;
    }

    // stars and slashes
    fn parseTerm(self: *Parser) anyerror!f64 {
        var result = try self.parseFactor();

        while (self.current == .star or self.current == .slash) {
            const op = self.current;
            try self.advance();
            const rhs = try self.parseFactor();
            if (op == .slash) {
                if (rhs == 0) return Error.DivisionByZero;
                result /= rhs;
            } else {
                result *= rhs;
            }
        }

        return result;
    }

    // brackets
    fn parseFactor(self: *Parser) anyerror!f64 {
        switch (self.current) {
            .number => |val| {
                try self.advance();
                return val;
            },
            .minus => {
                try self.advance();
                return -(try self.parseFactor());
            },
            .lparen => {
                try self.advance();
                const val = try self.parseExpr();
                if (self.current != .rparen) {
                    return Error.MismatchedParentheses;
                }
                try self.advance();
                return val;
            },
            else => return Error.UnexpectedToken,
        }
    }
};
