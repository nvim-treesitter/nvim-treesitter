module test::app;
// <- @keyword.type
//           ^^^ @module

import std::io;
// <- @keyword.import
//          ^^ @module

const int LIMIT = 10;
// <- @keyword
//    ^^^ @type.builtin
//        ^^^^^ @constant
//                ^^ @number

struct Point
// <- @keyword.type
//     ^^^^^ @type
{
    float x;
//  ^^^^^ @type.builtin
//        ^ @variable.member
}

fn int Point.add(Point* self, int n = 2)
// <- @keyword.function
//     ^^^^^ @type
//           ^^^ @function.method
//                                ^ @variable.parameter
{
    foreach (i, x : list)
//  ^^^^^^^ @keyword.repeat
    {
        if (n == 1 && self != null)
//      ^^ @keyword.conditional
//                 ^^ @operator
//                            ^^^^ @constant.builtin
        {
            io::printn("a\n");
//          ^^ @module
//              ^^^^^^ @function.call
//                     ^^ @string
//                       ^^ @string.escape
        }
    }
    return n;
//  ^^^^^^ @keyword.return
//         ^ @variable
}
