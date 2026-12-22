void f() {
    foobar(a, baz(
        b
    ));
    foobar(a,
           baz(
               b,
               c));
    foobar(a, (struct s){
        .b = 1,
    });
}
