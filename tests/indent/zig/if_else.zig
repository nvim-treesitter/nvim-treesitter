fn f(a: bool) u8 {
    if (a) {
        b();
    }
    c();
    if (a)
        b();
    const x = if (a)
        1
    ;
    return switch (x) {
        1 => 2,
    };
}
