pub fn run() {
  1
  // <- @number
  |> add(_, 2)
  // <- @operator
  // ^^^ @function.call
  //    ^ @punctuation.bracket
  //     ^ @character.special
  //      ^ @punctuation.delimiter
  //        ^ @number
  //         ^ @punctuation.bracket
  |> add(3)
  // <- @operator
  // ^^^ @function.call
  //    ^ @punctuation.bracket
  //     ^ @number
  //      ^ @punctuation.bracket
}
