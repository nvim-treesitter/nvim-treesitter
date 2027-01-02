(comment) @comment @spell

(value) @string

((value) @variable
  (#lua-match? @variable "^%$"))

[
  (location_modifier)
  "="
] @operator

[
  (keyword)
  "location"
] @keyword

((keyword) @keyword.import
  (#any-of? @keyword.import "include" "load_module"))

[
  "if"
  "map"
] @keyword.conditional

(boolean) @boolean

[
  (auto)
  (constant)
  (level)
  (connection_method)
] @constant.builtin

[
  (var)
  (condition)
] @variable.builtin

[
  (file)
  (mask)
] @string.special.path

[
  (string_literal)
  (quoted_string_literal)
] @string

(directive
  (variable
    (keyword) @variable.parameter))

(location_route) @string.special

";" @punctuation.delimiter

[
  (numeric_literal)
  (time)
  (size)
  (cpumask)
] @number

[
  "{"
  "}"
] @punctuation.bracket
