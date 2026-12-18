[
  (true)
  (false)
] @constant.builtin

(null) @constant.builtin

(number) @number

(struct_field
  key: (_) @keyword)

(enum) @constant

(union
  (enum) @function)

[
  (string)
  (line_string)*
] @string

(comment) @comment

(escape_sequence) @string.escape

"," @punctuation.delimiter

[
  "["
  "]"
  "{"
  "}"
  "("
  ")"
] @punctuation.bracket
