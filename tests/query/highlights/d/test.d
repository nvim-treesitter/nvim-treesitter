module app;
// <- @keyword.type
//     ^^^ @module

import std.stdio;
// <- @keyword.import
//     ^^^ @module

struct Point
// <- @keyword.type
//     ^^^^^ @type
{
    int x = 1;
//  ^^^ @type.builtin
//      ^ @variable.member
//          ^ @number
}

int add(int a, double b)
//  ^^^ @function
//          ^ @variable.parameter
{
    foreach (i; 0 .. 10)
//  ^^^^^^^ @keyword.repeat
//              ^ @number
    {
        if (a > 1 && b < 2.5)
//      ^^ @keyword.conditional
//                ^^ @operator
//                       ^^^ @number.float
            writeln("a\n", 'c', true, null);
//          ^^^^^^^ @function.call
//                  ^^ @string
//                         ^^^ @character
//                              ^^^^ @boolean
//                                    ^^^^ @constant.builtin
    }
    return a;
//  ^^^^^^ @keyword.return
}
