/// <summary>
/// Adds one to <c>x</c>
/// </summary>
// ^ @comment.documentation
//    ^ @tag
let inc x = x + 1

/// Plain text, not XML
//  ^ @comment.documentation
//            ^ !operator
let a = 1

/// <summary>Unclosed
//   ^ @tag
let b = 2

/// <summary title="x">Separate</summary>
//           ^ @tag.attribute
let c = 3
