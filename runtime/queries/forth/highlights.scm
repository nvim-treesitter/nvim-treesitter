(core) @function.builtin

(operator) @operator

(word) @variable

((word) @constant
  (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$"))

(word_definition
  .
  (start_definition)
  .
  (word) @function)

(number) @number

(number
  (float_number) @number.float)

(number
  (character_literal) @character)

(string) @string

[
  (start_definition)
  (end_definition)
] @punctuation.delimiter

(comment) @comment @spell
