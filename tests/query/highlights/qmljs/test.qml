import QtQuick 2.15
// <- @keyword.import

Rectangle {
// <- @type
    id: root
//  ^^ @property
//      ^^^^ @variable
    property int count: 0
//  ^^^^^^^^ @keyword
//               ^^^^^ @property
//                      ^ @number
    signal activated(string name)
//  ^^^^^^ @keyword
//         ^^^^^^^^^ @function
    font.a.b: 2
//  ^^^^ @property
//       ^ @property
//         ^ @property
    width: 1.5
//  ^^^^^ @property

    function add(n) {
//  ^^^^^^^^ @keyword.function
//           ^^^ @function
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
