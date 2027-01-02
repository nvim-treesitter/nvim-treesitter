import QtQuick 2.15
// <- @keyword.import

Rectangle {
// <- @type
    id: root
//  ^^ @property
//      ^^^^ @variable
    property int count: 0
//  ^^^^^^^^ @keyword
//               ^^^^^ @variable.member
//                      ^ @number
    signal activated(string name)
//  ^^^^^^ @keyword
//         ^^^^^^^^^ @function
    font.a.b: 2
//  ^^^^ @variable.member
//       ^ @variable.member
//         ^ @variable.member
    width: 1.5
//  ^^^^^ @variable.member

    function add(n) {
//  ^^^^^^^^ @keyword.function
//           ^^^ @function.method
        if (n === null) {
//      ^^ @keyword.conditional
//            ^^^ @operator
//                ^^^^ @constant.builtin
            return "none";
//          ^^^^^^ @keyword.return
//                 ^^^^^^ @string
        }
        console.log(root.count, true);
//              ^^^ @function.method.call
//                       ^^^^^ @variable.member
//                              ^^^^ @boolean
    }
}
