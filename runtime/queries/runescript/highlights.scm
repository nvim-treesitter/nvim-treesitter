; Variables
(identifier) @variable

(local_variable
  "$" @attribute.builtin)

(game_variable
  [
    "%"
    ".%"
  ] @attribute.builtin)

(constant_variable
  "^" @attribute.builtin)

(parameter
  (local_variable
    name: (identifier) @variable.parameter))

; Scripts
(script
  trigger: (identifier) @keyword.function
  subject: (identifier) @function)

; Calls
(call
  [
    "~"
    "@"
  ]? @attribute.builtin
  callee: (identifier) @function.call)

; Literals
((literal) @boolean
  (#any-of? @boolean "true" "false"))

(literal
  "null" @constant.builtin)

(integer_literal) @number

(coord_literal) @string.special

(comment) @comment @spell

[
  (string_fragment)
  "\""
] @string

(escape_sequence) @string.escape

(string_tag) @punctuation.special

; Types
(type) @type

(parameter_type) @type

; Tokens
[
  ";"
  ":"
  ","
] @punctuation.delimiter

[
  "("
  ")"
  "{"
  "}"
  "["
  "]"
] @punctuation.bracket

[
  "*"
  "/"
  "+"
  "-"
  "&"
  "|"
  ">"
  ">="
  "<"
  "<="
  "="
  "!"
] @operator

(arithmetic
  "%" @operator)

(string_interpolation
  [
    "<"
    ">"
  ] @punctuation.special)

(def_type_keyword) @keyword

"return" @keyword.return

"while" @keyword.repeat

[
  "default"
  "if"
  "else"
  "case"
  (switch_type_keyword)
] @keyword.conditional

"calc" @keyword.operator
