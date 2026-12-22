// Package main is a test.
package main
// <- @keyword.import
//      ^^^^ @module

import "fmt"
// <- @keyword.import
//     ^^^^^ @string

const Limit = 10
// <- @keyword
//    ^^^^^ @constant
//          ^ @operator
//            ^^ @number

type Point struct {
// <- @keyword.type
//   ^^^^^ @type.definition
//         ^^^^^^ @keyword.type
	X, Y float64
 // <- @variable.member
//    ^^^^^^^ @type.builtin
}

func (p *Point) Add(q Point) error {
// <- @keyword.function
//    ^ @variable.parameter
//      ^ @operator
//              ^^^ @function.method
//                           ^^^^^ @type.builtin
	for i := 0; i < Limit; i++ {
 // <- @keyword.repeat
//   ^ @variable
//     ^^ @operator
		if q.X == 0.5 && p != nil {
//^^ @keyword.conditional
//     ^ @variable.member
//          ^^^ @number.float
//              ^^ @operator
//                      ^^^ @constant.builtin
			fmt.Println("x\n", len("a"), 'c', true)
//     ^^^^^^^ @function.method.call
//               ^^ @string.escape
//                    ^^^ @function.builtin
//                              ^^^ @character
//                                   ^^^^ @boolean
		}
	}
	go run()
 // <- @keyword.coroutine
//  ^^^ @function.call
	return nil
 // <- @keyword.return
}
