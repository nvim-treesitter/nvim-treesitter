import QtQuick

Item {
    function test(n) {
        return /^a+$/.test(n);
//              ^^^^ @regex
//      ^^^^^^ !@regex
    }
}
