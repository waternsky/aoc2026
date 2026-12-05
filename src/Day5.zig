const std = @import("std");

const Day5 = @This();

input: []const u8,

fn operation(num: usize, op: []const u8) !usize {
    var buffer: [32]u8 = undefined;

    if (std.mem.eql(u8, op, "oct")) {
        const octal = try std.fmt.bufPrint(&buffer, "{o}", .{num});
        return try std.fmt.parseInt(usize, octal, 10);
    }
    if (std.mem.eql(u8, op, "bksp")) {
        return num / 10;
    }
    if (op[0] == '*') {
        return num * try std.fmt.parseInt(usize, op[1..], 10);
    }
    if (op[0] == '/') {
        return num / try std.fmt.parseInt(usize, op[1..], 10);
    }
    if (op.len == 4 and std.mem.eql(u8, op[1..3], "->")) {
        const nstr = try std.fmt.bufPrint(&buffer, "{d}", .{num});
        for (nstr) |*c| {
            if (c.* == op[0]) c.* = op[3];
        }
        return try std.fmt.parseInt(usize, nstr, 10);
    }

    const tmp = try std.fmt.parseInt(usize, op[0..], 10);
    // std.debug.print("{s}, {d}, {d}\n", .{ op, num, tmp });
    return 10 * num + tmp;
}

pub fn problem1(d: *const Day5) !usize {
    var iter = std.mem.tokenizeAny(u8, d.input, " []\n");

    var gpa: std.heap.DebugAllocator(.{}) = .init;
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var buttons: std.ArrayList([]const u8) = .empty;
    defer buttons.deinit(allocator);

    while (iter.next()) |button| {
        try buttons.append(allocator, button);
    }

    var results: std.ArrayList(usize) = .empty;
    defer results.deinit(allocator);

    var total: usize = 0;

    try results.append(allocator, 0);

    for (0..3) |_| {
        const len = results.items.len;
        for (0..len) |i| {
            const num = results.items[i];
            for (buttons.items) |button| {
                const res = try operation(num, button);
                if (std.mem.findScalar(usize, results.items, res) != null) continue;
                try results.append(allocator, res);
            }
        }
    }

    for (results.items) |num| {
        // std.debug.print("{d}\n", .{num});
        total += num;
    }

    return total;
}

pub fn problem2(d: *const Day5) !u64 {
    var iter = std.mem.tokenizeAny(u8, d.input, " []\n");

    var gpa: std.heap.DebugAllocator(.{}) = .init;
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var buttons: std.ArrayList([]const u8) = .empty;
    defer buttons.deinit(allocator);

    while (iter.next()) |button| {
        try buttons.append(allocator, button);
    }

    var results: std.ArrayList(u64) = .empty;
    defer results.deinit(allocator);

    var total: u64 = 0;

    try results.append(allocator, 0);
    var prev_len: u64 = 0;
    var next_len: u64 = 1;

    while (true) {
        const len = results.items.len;
        for (0..len) |i| {
            const num = results.items[i];
            for (buttons.items) |button| {
                const res = try operation(num, button);
                if (res / 10000 != 0) continue;
                if (std.mem.findScalar(u64, results.items, res) != null) continue;
                try results.append(allocator, res);
            }
        }
        prev_len = next_len;
        next_len = results.items.len;
        if (next_len == prev_len) break;
    }

    for (results.items) |num| {
        total += num;
    }

    return total;
}
