actor Counter {
// <- @keyword.type
  lazy var prefix = 1
//^^^^ @keyword.modifier
//         ^^^^^^ @variable.member
}

infix operator +++: Additive
// <- @keyword
//    ^^^^^^^^ @keyword

prefix func - (x: Int) throws(MyError) -> Int {
// <- @keyword.modifier
//                     ^^^^^^ @keyword.exception
//                            ^^^^^^^ @type
  if case .some(let y) = x { }
//   ^^^^ @keyword.conditional
  return x is Int
//         ^^ @keyword.operator
}
