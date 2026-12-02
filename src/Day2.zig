const std = @import("std");

const Day2 = @This();

const waypoints = "roygbv";

input: []const u8,

fn get_idx(w: u8) usize {
    return switch (w) {
        'r' => 0,
        'o' => 1,
        'y' => 2,
        'g' => 3,
        'b' => 4,
        'v' => 5,
        else => unreachable,
    };
}

pub fn problem1(d: *const Day2) !usize {
    std.debug.print("{s}", .{d.input});
    var current: u8 = 'r';
    var distance: usize = 0;

    for (d.input) |w| {
        if (w == '\n') break;
        const a = get_idx(current);
        const b = get_idx(w);
        distance += if (b > a) b - a else 6 + b - a;
        current = w;
    }

    return distance;
}

fn next_farthest_idx(idx: usize, counts: [waypoints.len]usize) usize {
    for (0..6) |i| {
        const check = (idx + 6 - i) % 6;
        if (counts[check] != 0) {
            return check;
        }
    }
    return 10;
}

pub fn problem2(d: *const Day2) !usize {
    var counts = [waypoints.len]usize{ 0, 0, 0, 0, 0, 0 };

    for (d.input) |w| {
        if (w == '\n') break;
        counts[get_idx(w)] += 1;
    }

    var distance: usize = 0;
    var current: usize = 0;
    var next = next_farthest_idx(current, counts);
    while (next != 10) {
        // std.debug.print("current: {d}, next: {d}\n", .{ current, next });
        if (next == current) {
            distance += counts[current] * 6;
            counts[current] = 0;
            // std.debug.print("counts: {any}\n", .{counts});
            next = next_farthest_idx(current, counts);
        } else {
            distance += (next + 6 - current) % 6;
            current = next;
            counts[next] -= 1;
            next = next_farthest_idx(current, counts);
        }
    }

    return distance;
}
