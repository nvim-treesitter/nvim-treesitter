using System;
// <- @keyword.import
//          ^ @punctuation.delimiter

namespace Test
// <- @keyword.type
//        ^^^^ @module
{
    public class Point : IShape
//  ^^^^^^ @keyword.modifier
//         ^^^^^ @keyword.type
//               ^^^^^ @type
//                     ^ @punctuation.delimiter
//                       ^^^^^^ @type
    {
        private const int Max = 10;
//      ^^^^^^^ @keyword.modifier
//              ^^^^^ @keyword.modifier
//                    ^^^ @type.builtin
//                        ^^^ @variable.member
//                              ^^ @number

        public string Name { get; set; }
//             ^^^^^^ @type.builtin
//                    ^^^^ @variable.member
//                           ^^^ @keyword

        public async Task<int> Run(string arg, double x = 1.5)
//             ^^^^^ @keyword.coroutine
//                   ^^^^ @type
//                             ^^^ @function.method
//                                        ^^^ @variable.parameter
//                                                        ^^^ @number.float
        {
            if (arg == null || !this.Ready)
//          ^^ @keyword.conditional
//                  ^^ @operator
//                     ^^^^ @constant.builtin
//                              ^^^^ @variable.builtin
                throw new ArgumentException("bad\n");
//              ^^^^^ @keyword.exception
//                    ^^^ @keyword.operator
//                        ^^^^^^^^^^^^^^^^^ @type
//                                          ^^^^ @string
//                                              ^^ @string.escape
            foreach (var c in arg)
//          ^^^^^^^ @keyword.repeat
//                         ^^ @keyword.operator
                Console.WriteLine($"{c}", 'a', true);
//                      ^^^^^^^^^ @function.method.call
//                                        ^^^ @character
//                                             ^^^^ @boolean
            return await Next();
//          ^^^^^^ @keyword.return
//                 ^^^^^ @keyword.coroutine
//                       ^^^^ @function.method.call
            arg?.Trim();
//             ^ @punctuation.delimiter
//               ^^^^ @function.method.call
        }

        [field: Foo]
//       ^^^^^ @keyword
//            ^ @punctuation.delimiter
//              ^^^ @attribute
        private System.Text.Encoding encoding;
//              ^^^^^^ @module
//                     ^^^^ @module
//                          ^^^^^^^^ @type

        [System.Obsolete]
//              ^^^^^^^^ @attribute
        private System.Collections.Generic.List<int> list;
//                                         ^^^^ @type
    }
}
