package config
// <- @keyword.import
//      ^^^^^^ @module

import "strings"
// <- @keyword.import
//     ^^^^^^^^^ @string

let limit = 10
// <- @keyword
//          ^^ @number

#Person: {
// <- @type
//     ^ @punctuation.delimiter
	name:  string & strings.MinRunes(1)
 // <- @variable.member
//      ^^^^^^ @type.builtin
//             ^ @operator
//                       ^^^^^^^^ @function.call
	age?:  int | *null
//      ^^^ @type.builtin
//          ^ @operator
//             ^^^^ @constant.builtin
	admin: true
//      ^^^^ @boolean
	size: 1.5
//     ^^^ @number.float
	if age > 1 {
 // <- @keyword.conditional
//      ^ @operator
		label: "a\n"
//         ^^ @string.escape
	}
	list: [for x in [1, 2] {x}]
//      ^^^ @keyword.repeat
//            ^^ @keyword.operator
}
