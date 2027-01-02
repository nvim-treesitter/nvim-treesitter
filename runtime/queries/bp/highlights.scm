(comment) @comment @spell

(operator) @operator

(integer_literal
  "-" @operator)

[
  ","
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(boolean_literal) @boolean

(integer_literal) @number

[
  (raw_string_literal)
  (interpreted_string_literal)
] @string

(escape_sequence) @string.escape

(identifier) @variable

(module
  type: (identifier) @function.call)

(property
  field: (identifier) @property)

[
  (unset)
  (any)
] @constant.builtin

(condition
  name: (identifier) @function.builtin)

(select_expression
  "select" @keyword.conditional)

(default) @keyword.conditional
