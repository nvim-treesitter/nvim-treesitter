package app
// <- @keyword.import

import scala.collection.mutable
// <- @keyword.import

abstract class Point(val x: Int, y: Double) extends Shape {
// <- @keyword.modifier
//       ^^^^^ @keyword.type
//             ^^^^^ @type
//                          ^^^ @type
//                                          ^^^^^^^ @keyword
//                                                  ^^^^^ @type
  private val limit = 10
//^^^^^^^ @keyword.modifier
//        ^^^ @keyword
//                    ^^ @number

  def add[T](other: T): Int = {
//^^^ @keyword.function
//    ^^^ @function.method
//           ^^^^^ @variable.parameter
//                  ^ @type
    for (i <- 0 until limit) {
//  ^^^ @keyword.repeat
//         ^^ @operator
      if (i == 1 && this != null) {
//    ^^ @keyword.conditional
//                  ^^^^ @variable.builtin
//                          ^^^^ @constant.builtin
        println(s"value: $x\n")
//      ^^^^^^^ @function.call
//                ^^^^^ @string
        mutable.ListBuffer(other).append(Some(1))
//              ^^^^^^^^^^ @constructor
//                                ^^^^^^ @function.method.call
//                                       ^^^^ @constructor
      }
    }
    other match {
//        ^^^^^ @keyword.conditional
      case 'a' => 1.5
//    ^^^^ @keyword.conditional
//         ^^^ @character
//                ^^^ @number.float
      case _ => throw new Exception("bad", true)
//              ^^^^^ @keyword.exception
//                    ^^^ @keyword.operator
//                                  ^^^^^ @string
//                                         ^^^^ @boolean
    }
  }
}
