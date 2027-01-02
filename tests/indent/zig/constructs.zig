const Error = error{
    OutOfMemory,
    Unexpected,
};

const Handle = opaque {
    pub fn close(h: *Handle) void {
        _ = h;
    }
};

const Mode = struct {
    raw: if (safe)
        enum { none, value }
    else
        void = if (safe) .none else {},

    const ReadError =
        std.fs.File.OpenError ||
        std.fs.File.ReadError ||
        error{Other};
};

fn convert(x: u8, value: anytype) !u8 {
    const y = switch (x) {
        1 => 2,
        'a',
        'b',
        => 3,
        4 => if (x > 2)
            4
        else
            5,
        5 => x > 2 and
            x < 4,
        else => switch (value) {
            0 => {
                return 1;
            },
            else => unreachable,
        },
    };

    const text =
        \\multiline
        \\  string
    ;

    if (x > 2 and
        y > 2)
    {
        return 1;
    } else if (x > 3 or
        y > 3)
    {
        return 2;
    } else {
        return 3;
    }

    while (x < 3 and
        y < 3)
    {
        break;
    }

    print(
        \\{s}
        \\
    , .{
        text,
    });

    print(
        \\{s}
    ,
        text,
    );

    const reader = file
        .reader(&buffer)
        .adapt(.{
            .limit = 1,
        });

    const result = parse(text) catch
        return error.Invalid;

    return .{
        .query = query,
        .result = parse(text) catch
            @panic("invalid"),
        .flag = x > 1 or
            y > 1,
    };
}

fn syscall(number: usize, arg1: usize) usize {
    return asm volatile ("syscall"
        : [ret] "={rax}" (-> usize),
        : [number] "{rax}" (number),
          [arg1] "{rdi}" (arg1),
        : .{ .rcx = true, .memory = true });
}

fn barrier(value: u32) void {
    asm volatile (""
        :
        : [value] "r" (value),
    );
}
