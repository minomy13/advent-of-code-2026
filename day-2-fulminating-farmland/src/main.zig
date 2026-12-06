const std = @import("std");

const WAYPOINTS = [_]u8{ 'r', 'o', 'y', 'g', 'b', 'v' };

pub fn main(init: std.process.Init) !void {
    const cwd = std.Io.Dir.cwd();

    const input_file = try cwd.openFile(init.io, "input.txt", .{});
    defer input_file.close(init.io);

    var input: [1024]u8 = @splat(0);
    var reader = input_file.reader(init.io, &input);
    _ = &reader.interface.readSliceAll(&input);

    var result: usize = 0;
    for (input, 0..) |w, i| {
        if (w == '\n' or w == 0) break;
        result += findDistance(if (i == 0) WAYPOINTS[0] else input[i - 1], w);
    }

    std.debug.print("Total length is {}", .{result});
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
