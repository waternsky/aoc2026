const std = @import("std");

const Day4 = @This();

const colors = "roygbv";
input: []const u8,

fn validate_substr(substr: []const u8, str: []const u8) bool {
    if (substr.len > str.len) return false;

    var idx: usize = 0;

    while (idx < str.len) : (idx += 1) {
        if (str[idx] == '?') continue;
        if (substr[idx % substr.len] != str[idx]) return false;
    }

    return true;
}

fn gen_str(allocator: std.mem.Allocator, len: usize) ![][]u8 {
    const strs = try allocator.alloc([]u8, std.math.pow(usize, 6, len));

    for (strs) |*str| {
        str.* = try allocator.alloc(u8, len);
    }

    if (len == 1) {
        for (strs, 0..) |str, i| str[0] = colors[i];
        return strs;
    }

    const prev_strs = try gen_str(allocator, len - 1);

    for (prev_strs, 0..) |prev, pidx| {
        for (colors, 0..) |c, i| {
            const out = strs[pidx * colors.len + i];
            @memcpy(out[0..(len - 1)], prev);
            out[len - 1] = c;
        }
    }

    return strs;
}

fn validate(len: usize, str: []const u8) !bool {
    if (len == str.len) return true;

    var arena: std.heap.ArenaAllocator = .init(std.heap.page_allocator);
    defer arena.deinit();
    const allocator = arena.allocator();

    const all_strs = try gen_str(allocator, len);

    for (all_strs) |s| {
        if (validate_substr(s, str)) return true;
    }

    return false;
}

fn sub_str_len(str: []const u8) !usize {
    var len: usize = 1;

    while (len <= str.len) : (len += 1) {
        if (try validate(len, str)) return len;
    }

    return len;
}

pub fn problem1(d: *const Day4) !usize {
    var iter = std.mem.tokenizeScalar(u8, std.mem.trim(u8, d.input, "\t\r\n"), '\n');
    var total: usize = 0;

    while (iter.next()) |str| {
        total += try optimised_sub_str_len(str);
    }

    return total;
}

pub fn problem2(d: *const Day4) !usize {
    var arena: std.heap.ArenaAllocator = .init(std.heap.page_allocator);
    defer arena.deinit();
    const allocator = arena.allocator();

    var count: usize = 0;
    for (d.input) |c| {
        if (c == '\n') continue;
        count += 1;
    }

    const bigstr = try allocator.alloc(u8, count);

    var iter = std.mem.tokenizeScalar(u8, std.mem.trim(u8, d.input, "\t\r\n"), '\n');

    var i: usize = 0;
    while (iter.next()) |str| {
        @memcpy(bigstr[i..(i + str.len)], str);
        i += str.len;
    }

    return try optimised_sub_str_len(bigstr);
}

fn optimised_validate(len: usize, str: []const u8) !bool {
    if (len == str.len) return true;

    var arena: std.heap.ArenaAllocator = .init(std.heap.page_allocator);
    defer arena.deinit();
    const allocator = arena.allocator();

    var substr = try allocator.alloc(u8, len);

    for (0..len) |i| {
        substr[i] = '?';
    }

    for (str, 0..) |c, i| {
        const ch = substr[i % len];
        if (ch != '?') {
            if (c != '?' and ch != c) return false;
        }
        if (c != '?') {
            substr[i % len] = c;
        }
    }

    return true;
}

fn optimised_sub_str_len(str: []const u8) !usize {
    var len: usize = 1;

    while (len <= str.len) : (len += 1) {
        const ans = try optimised_validate(len, str);
        if (ans) return len;
    }

    return len;
}
