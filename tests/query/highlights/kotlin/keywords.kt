class Foo<T>(b: Bar) : Bar by b where T : Baz {
//                         ^^ @keyword
//                              ^^^^^ @keyword
    val where by lazy { 1 }
//      ^^^^^ @variable
//            ^^ @keyword
}
