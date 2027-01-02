; highlights.scm
[
  "*"
  "/"
  "%"
  "+"
  "-"
  ">"
  ">="
  "<"
  "<="
  "="
  "=~"
  "!="
  "!~"
] @operator

[
  "{"
  "}"
  "["
  "]"
  "("
  ")"
] @punctuation.bracket

(float_literal) @number.float

(string_literal) @string

(metric_name) @type

[
  (range_selection)
  (subquery_range_selection)
] @number

(label_name) @variable.member

((label_name)
  [
    "=~"
    "!~"
  ]
  (label_value) @string.regexp)

((label_name)
  [
    "="
    "!="
  ]
  (label_value) @string)

(function_name) @function.call

(comment) @comment @spell
