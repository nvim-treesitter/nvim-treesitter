macro_rules! foo {
    ($a:expr, $($b:tt)*) => {
        if $a {
            foo!($($b)*);
        }
        $(
            bar($b);
        )*
    };
}
