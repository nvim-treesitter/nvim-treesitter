[
  (byte)
  (address)
  (hexadecimal)
  (integer)
] @number

(identifier) @variable

(bad_instruction) @comment.warning

(code_location
  (identifier) @function.call)

(comment) @comment

(instruction) @function.builtin

(memory_dump) @string

[
  "<"
  ">"
] @punctuation.bracket

"+" @operator

":" @punctuation.delimiter
