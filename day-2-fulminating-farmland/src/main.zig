const std = @import("std");

const WAYPOINTS = [_]u8{ 'r', 'o', 'y', 'g', 'b', 'v' };

pub fn main(init: std.process.Init) !void {
    const cwd = std.Io.Dir.cwd();

    const input_file = try cwd.openFile(init.io, "input.txt", .{});
    defer input_file.close(init.io);

    var input: [1024]u8 = @splat(0);
    var reader = input_file.reader(init.io, &input);
    _ = &reader.interface.readSliceAll(&input);

    std.debug.print("Total length is {}\n", .{findSequenceDistance(input)});
    std.debug.print("Longest possible length is {}\n", .{findLongestDistance(input)});
}

fn findDistance(a: u8, b: u8) usize {
    var i: usize = for (WAYPOINTS, 0..) |w, i| {
        if (w == a) break i;
    } else {
        return 0;
    };
    var len: usize = 0;
    while (b != WAYPOINTS[i]) : (i = (i + 1) % WAYPOINTS.len) {
        len += 1;
    }
    std.log.debug("distance between {c} and {c} is {}", .{ a, b, len });
    return if (len == 0) WAYPOINTS.len else len;
}

fn findSequenceDistance(input: [1024]u8) usize {
    var result: usize = 0;
    for (input, 0..) |w, i| {
        if (w == '\n' or w == 0) break;
        result += findDistance(if (i == 0) WAYPOINTS[0] else input[i - 1], w);
    }
    return result;
}

fn findLongestDistance(input: [1024]u8) usize {
    var counts: [WAYPOINTS.len]usize = @splat(0);
    var len: usize = 0;

    for (WAYPOINTS, 0..) |w, i| {
        for (input) |in| if (w == in) {
            counts[i] += 1;
        };
    }

    var last_populated: u8 = 0;
    var i: isize = 0;
    while (true) : (i = @mod(i - 1, WAYPOINTS.len)) {
        if (counts[@intCast(i)] == 0) continue;

        const current_waypoint = WAYPOINTS[@intCast(i)];
        if (len == 0) {
            len += findDistance('r', current_waypoint);
        }
        if (last_populated != 0) {
            len += findDistance(last_populated, current_waypoint);
        }
        last_populated = current_waypoint;
        len += (counts[@intCast(i)] - 1) * WAYPOINTS.len;

        if (i == 1) return len;
    }
}
