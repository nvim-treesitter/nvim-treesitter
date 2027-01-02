import gleam/io
// <- @keyword.import
//     ^ @module
//          ^ @punctuation.delimiter
//           ^ @module

import cat as kitten
// <- @keyword.import
//     ^ @module
//         ^ @keyword.import
//            ^ @module

import animal/cat.{Cat, stroke}
// <- @keyword.import
//     ^ @module
//           ^ @punctuation.delimiter
//               ^ @punctuation.delimiter
//                ^ @punctuation.bracket
//                 ^^^ @type
//                    ^ @punctuation.delimiter
//                      ^^^^^^ @function
//                            ^ @punctuation.bracket
