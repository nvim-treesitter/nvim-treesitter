(comment) @comment @spell

"source" @keyword.import

[
  "exec"
  "execr"
  "exec-once"
  "execr-once"
  "exec-shutdown"
] @keyword

(keyword
  (name) @keyword)

(assignment
  (name) @property)

(section
  (name) @markup.heading)

(window_rule
  (name) @function.call)

(section
  device: (device_name) @string.special)

(variable) @variable

"$" @punctuation.special

(boolean) @boolean

[
  (string)
  (string_literal)
] @string

(source
  (string) @string.special.path)

(mod) @constant.builtin

[
  "rgb"
  "rgba"
] @function.builtin

[
  (number)
  (legacy_hex)
  (angle)
  (hex)
  "deg"
] @number

[
  ","
  ";"
  ":"
  "x"
  "@"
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
  "="
  "-"
  "+"
] @operator
