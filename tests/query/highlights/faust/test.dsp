import("stdfaust.lib");
// <- @keyword.import
//     ^^^^^^^^^^^^^^ @string.special.path

declare name "test";
// <- @keyword

gain = hslider("gain", 0.5, 0, 1, 0.01);
// <- @variable
//   ^ @operator
//     ^^^^^^^ @function.builtin
//                     ^^^ @number.float
add(x, y) = x + y;
// <- @function
//  ^ @variable.parameter
//            ^ @operator
process = _ : *(gain) <: _, _ with { a = 1; };
// <- @variable.builtin
//          ^ @operator
//                    ^^ @operator
//                        ^ @operator
//                            ^^^^ @keyword
