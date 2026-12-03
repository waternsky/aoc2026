const std = @import("std");

const Day3 = @This();

input: []const u8,

fn create_2darray(allocator: std.mem.Allocator, str: []const u8) ![][]u8 {
    var iter = std.mem.tokenizeScalar(u8, str, '\n');
    const cols = iter.peek().?.len;
    // need to add +1 in str.len because we trim the input
    const rows = (1 + str.len) / (1 + cols);

    const matrix = try allocator.alloc([]u8, rows);
    for (matrix) |*row| {
        row.* = try allocator.alloc(u8, cols);
    }

    var i: usize = 0;
    while (iter.next()) |token| {
        for (0..token.len) |j| {
            matrix[i][j] = token[j];
        }

        i += 1;
    }

    return matrix;
}

fn num_square(row: usize, col: usize, rows: usize, cols: usize, matrix: [][]u8) usize {
    if (matrix[row][col] == '.' or row == rows - 1 or col == cols - 1) return 0;

    var count: usize = 0;

    for (col + 1..cols) |i| {
        if (matrix[row][i] == '.') continue;
        if (i - col + row < rows and matrix[i - col + row][col] == '#' and matrix[i - col + row][i] == '#') count += 1;
    }

    return count;
}

fn num_slanted_square(row: usize, col: usize, rows: usize, cols: usize, matrix: [][]u8) usize {
    if (matrix[row][col] == '.' or row == rows - 1 or col == 0) return 0;

    var count: usize = 0;

    // for fixed (row, col) possible col, < col
    // possible row, > row

    // i, j here denotes left corner
    for ((row + 1)..rows) |i| {
        for (0..col) |j| {
            if (matrix[i][j] == '.') continue;
            const dx = col - j;
            const dy = i - row;
            const bottom_row = i + dx;
            const bottom_col = j + dy;
            const right_row = row + dx;
            const right_col = col + dy;

            if (bottom_row >= rows or bottom_col >= cols or right_row >= rows or right_col >= cols) continue;

            if (matrix[bottom_row][bottom_col] == '#' and matrix[right_row][right_col] == '#') count += 1;
        }
    }

    return count;
}

pub fn problem1(d: *const Day3) !usize {
    var arena: std.heap.ArenaAllocator = .init(std.heap.page_allocator);
    defer arena.deinit();

    const allocator = arena.allocator();
    const matrix = try create_2darray(allocator, std.mem.trim(u8, d.input, "\t\r\n"));
    const rows = matrix.len;
    const cols = matrix[0].len;

    var count: usize = 0;

    for (0..rows) |row| {
        for (0..cols) |col| {
            count += num_square(row, col, rows, cols, matrix);
        }
    }

    return count;
}

pub fn problem2(d: *const Day3) !usize {
    var arena: std.heap.ArenaAllocator = .init(std.heap.page_allocator);
    defer arena.deinit();

    const allocator = arena.allocator();
    const matrix = try create_2darray(allocator, std.mem.trim(u8, d.input, "\t\r\n"));
    const rows = matrix.len;
    const cols = matrix[0].len;

    var count: usize = 0;

    for (0..rows) |row| {
        for (0..cols) |col| {
            count += num_square(row, col, rows, cols, matrix);
            count += num_slanted_square(row, col, rows, cols, matrix);
        }
    }

    return count;
}
