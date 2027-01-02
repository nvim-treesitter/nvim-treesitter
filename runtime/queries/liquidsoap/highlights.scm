(var) @variable

(op) @operator

(coerce
  (op) @punctuation.delimiter)

((op) @keyword.operator
  (#eq? @keyword.operator "mod"))

[
  "and"
  "or"
  "not"
  "%typeof"
] @keyword.operator

[
  "def"
  "fun"
  "def_end"
] @keyword.function

(let_decoration) @keyword.modifier

[
  "begin"
  "block_end"
  "let"
] @keyword

[
  "while"
  "do"
  "to"
  "for"
  "for_end"
  "while_end"
] @keyword.repeat

[
  "if"
  "then"
  "elsif"
  "else"
  "if_end"
] @keyword.conditional

[
  "try"
  "catch"
  "try_end"
  "finally"
] @keyword.exception

(try
  "do" @keyword.exception)

(inline_if
  [
    "?"
    ":"
  ] @keyword.conditional.ternary)

[
  "%ifdef"
  "%ifndef"
  "%ifencoder"
  "%ifnencoder"
  "%ifversion"
  "%else"
  "%endif"
  "%argsof"
] @keyword.directive

[
  "open"
  "%include"
  "%include_extra"
] @keyword.import

(encoder_name) @constant.builtin

(spread
  (op) @punctuation.special)

"~" @punctuation.special

(anonymous_argument
  (var) @variable.parameter)

(labeled_argument
  label: (var) @variable.parameter)

"." @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(app
  name: (var) @function.call)

(method) @function.method

(method_app
  name: (var) @function.method.call)

(string) @string

(string_interpolation
  [
    "#{"
    "}"
  ] @punctuation.special)

(integer) @number

(float) @number.float

(bool) @boolean

(comment) @comment @spell

(regexp) @string.regexp

(type) @type

[
  (type
    (var) @type)
  (source_type
    .
    (var) @type)
  (content_type
    (var) @type)
]
