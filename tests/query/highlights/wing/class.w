bring cloud;
// <- @keyword.import
//    ^ @module

class Foo {
// <- @keyword.type
//    ^   @type
//        ^ @punctuation.bracket
  name: str;
//^    @variable.member
//      ^   @type.builtin
//         ^ @punctuation.delimiter
  new(name:  str) {
//^    @keyword.function
//    ^    @variable
    this.name = name;
//      ^ @punctuation.delimiter
//       ^ @variable.member
//            ^ @operator
  }
}
