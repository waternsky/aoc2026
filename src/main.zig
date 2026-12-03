const std = @import("std");

const aoc2026 = @import("aoc2026");

pub fn main(init: std.process.Init) !void {
    var args = init.minimal.args.iterate();
    _ = args.skip();

    const day = std.fmt.parseInt(u8, args.next().?, 10) catch |e| {
        std.debug.panic(
            \\Usage: aoc2026 <day: u8> <problem: u8>
            \\Expected u8 found {}
        , .{e});
        return;
    };
    const problem = std.fmt.parseInt(u8, args.next().?, 10) catch |e| {
        std.debug.panic(
            \\Usage: aoc2026 <day: u8> <problem: u8>
            \\Expected u8 found {}
        , .{e});
        return;
    };

    var istest: bool = true;

    if (args.next()) |s| {
        if (std.mem.eql(u8, s, "-t")) {
            istest = true;
        }
    } else {
        istest = false;
    }

    // args will not be invoked after this point, safe to deinit
    args.deinit();

    std.log.info("day: {d}", .{day});
    std.log.info("problem: {d}", .{problem});
    std.log.info("test: {}", .{istest});

    switch (day) {
        1 => {
            var d = aoc2026.Day1{ .input = @embedFile("data/1.test.txt") };
            if (!istest) {
                d = aoc2026.Day1{ .input = @embedFile("data/1.txt") };
            }
            switch (problem) {
                1 => {
                    const res = try d.problem1();
                    std.debug.print("Day1: Problem1: {d}\n", .{res});
                },
                2 => {
                    const res = try d.problem2();
                    std.debug.print("Day1: Problem2: {d}\n", .{res});
                },
                else => std.debug.panic("There are only 2 problems in a day", .{}),
            }
        },
        2 => {
            var d = aoc2026.Day2{ .input = @embedFile("data/2.test.txt") };
            if (!istest) {
                d = aoc2026.Day2{ .input = @embedFile("data/2.txt") };
            }
            switch (problem) {
                1 => {
                    const res = try d.problem1();
                    std.debug.print("Day2: Problem1: {d}\n", .{res});
                },
                2 => {
                    const res = try d.problem2();
                    std.debug.print("Day2: Problem2: {d}\n", .{res});
                },
                else => std.debug.panic("There are only 2 problems in a day", .{}),
            }
        },
        3 => {
            var d = aoc2026.Day3{ .input = @embedFile("data/3.test.txt") };
            if (!istest) {
                d = aoc2026.Day3{ .input = @embedFile("data/3.txt") };
            }
            switch (problem) {
                1 => {
                    const res = try d.problem1();
                    std.debug.print("Day3: Problem1: {d}\n", .{res});
                },
                2 => {
                    const res = try d.problem2();
                    std.debug.print("Day3: Problem2: {d}\n", .{res});
                },
                else => std.debug.panic("There are only 2 problems in a day", .{}),
            }
        },
        else => std.debug.panic("Day not arrived yet ...", .{}),
    }
}
