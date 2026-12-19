[
  (true)
  (false)
] @boolean

(null) @constant.builtin

(number) @number

(struct_field
  key: (_) @property)

(enum) @constant

(union
  (enum) @function)

[
  (string)
  (line_string)*
] @string

(comment) @comment @spell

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
