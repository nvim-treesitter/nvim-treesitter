fn main() {
    (0_u8..10)
        .filter(|x| {
            x % 2 == 0
        })
        .map(|x| x + 1);

    identity(Foo {
        bar: "bar",
        baz: "baz",
    });

    let lower = if path
        .extension()
        .is_some_and(|e| e.eq_ignore_ascii_case("rs"))
    {
        1
    } else {
        2
    };
}
