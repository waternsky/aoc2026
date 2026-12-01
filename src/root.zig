//! By convention, root.zig is the root source file when making a package.
const std = @import("std");

pub const Day1 = struct {
    input: []const u8,

    pub fn problem1(d: *const @This()) !usize {
        var iter = std.mem.tokenizeScalar(u8, d.input, '\n');

        var gpa = std.heap.DebugAllocator(.{}){};
        const allocator = gpa.allocator();
        defer _ = gpa.deinit();

        var map = std.AutoHashMap(usize, usize).init(allocator);
        defer map.deinit();

        while (iter.next()) |token| {
            const num = try std.fmt.parseInt(usize, token, 10);
            const lookup = try map.getOrPut(num);
            if (lookup.found_existing) {
                lookup.value_ptr.* += 1;
            } else {
                lookup.value_ptr.* = 1;
            }
        }

        var first: ?std.AutoHashMap(usize, usize).Entry = null;
        var second: ?std.AutoHashMap(usize, usize).Entry = null;
        var third: ?std.AutoHashMap(usize, usize).Entry = null;

        var map_iter = map.iterator();

        while (map_iter.next()) |entry| {
            if (first == null) {
                first = entry;
            } else if (second == null) {
                if (entry.value_ptr.* > first.?.value_ptr.*) {
                    second = first;
                    first = entry;
                } else {
                    second = entry;
                }
            } else if (third == null) {
                if (entry.value_ptr.* > first.?.value_ptr.*) {
                    third = second;
                    second = first;
                    first = entry;
                } else if (entry.value_ptr.* > second.?.value_ptr.*) {
                    third = second;
                    second = entry;
                } else {
                    third = entry;
                }
            } else {
                // no entry is null
                if (entry.value_ptr.* > first.?.value_ptr.*) {
                    third = second;
                    second = first;
                    first = entry;
                } else if (entry.value_ptr.* > second.?.value_ptr.*) {
                    third = second;
                    second = entry;
                } else if (entry.value_ptr.* > third.?.value_ptr.*) {
                    third = entry;
                }
            }

            // std.debug.print("loop: {d}, {d}, {d}\n", .{
            //     if (first) |en| en.key_ptr.* else 0,
            //     if (second) |en| en.key_ptr.* else 0,
            //     if (third) |en| en.key_ptr.* else 0,
            // });
        }

        return first.?.key_ptr.* * second.?.key_ptr.* * third.?.key_ptr.*;
    }

    pub fn problem2(d: *const @This()) !usize {
        var iter = std.mem.tokenizeScalar(u8, d.input, '\n');

        var gpa = std.heap.DebugAllocator(.{}){};
        const allocator = gpa.allocator();
        defer _ = gpa.deinit();

        var map = std.AutoHashMap(usize, usize).init(allocator);
        defer map.deinit();

        while (iter.next()) |token| {
            const num = try std.fmt.parseInt(usize, token, 10);
            const lookup = try map.getOrPut(num);
            if (lookup.found_existing) {
                lookup.value_ptr.* += 1;
            } else {
                lookup.value_ptr.* = 1;
            }
        }

        var first: ?std.AutoHashMap(usize, usize).Entry = null;
        var second: ?std.AutoHashMap(usize, usize).Entry = null;
        var third: ?std.AutoHashMap(usize, usize).Entry = null;

        var map_iter = map.iterator();

        while (map_iter.next()) |entry| {
            if (first == null) {
                first = entry;
            } else if (second == null) {
                if (entry.value_ptr.* < first.?.value_ptr.*) {
                    second = first;
                    first = entry;
                } else {
                    second = entry;
                }
            } else if (third == null) {
                if (entry.value_ptr.* < first.?.value_ptr.*) {
                    third = second;
                    second = first;
                    first = entry;
                } else if (entry.value_ptr.* < second.?.value_ptr.*) {
                    third = second;
                    second = entry;
                } else {
                    third = entry;
                }
            } else {
                // no entry is null
                if (entry.value_ptr.* < first.?.value_ptr.*) {
                    third = second;
                    second = first;
                    first = entry;
                } else if (entry.value_ptr.* < second.?.value_ptr.*) {
                    third = second;
                    second = entry;
                } else if (entry.value_ptr.* < third.?.value_ptr.*) {
                    third = entry;
                }
            }

            // std.debug.print("loop: {d}, {d}, {d}\n", .{
            //     if (first) |en| en.key_ptr.* else 0,
            //     if (second) |en| en.key_ptr.* else 0,
            //     if (third) |en| en.key_ptr.* else 0,
            // });
        }

        return first.?.key_ptr.* * second.?.key_ptr.* * third.?.key_ptr.*;
    }
};
