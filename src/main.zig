const std = @import("std");

const aoc2026 = @import("aoc2026");
const NUM_DAYS = 4;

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

    inline for (1..(NUM_DAYS + 1)) |d| {
        if (day == d) return run_day(d, problem, istest);
    }

    std.debug.print("Day not arrived yet ...\n", .{});
}

fn run_day(comptime day: u8, problem: u8, istest: bool) !void {
    const Type = @field(aoc2026, std.fmt.comptimePrint("Day{d}", .{day}));
    const test_input = @embedFile(std.fmt.comptimePrint("data/{d}.test.txt", .{day}));
    const real_input = @embedFile(std.fmt.comptimePrint("data/{d}.txt", .{day}));

    var d = Type{ .input = if (istest) test_input else real_input };

    switch (problem) {
        1 => {
            const res = try d.problem1();
            std.debug.print("Day{d}: Problem1: {d}\n", .{ day, res });
        },
        2 => {
            const res = try d.problem2();
            std.debug.print("Day{d}: Problem2: {d}\n", .{ day, res });
        },
        else => std.debug.panic("There are only 2 problems in a day", .{}),
    }
}
