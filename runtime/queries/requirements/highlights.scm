; packages
(package) @variable

(extras
  (package) @variable.parameter)

(path) @string.special.path

(url) @string.special.url

; versions
(version_cmp) @operator

(version) @number

; markers
(marker_var) @variable.builtin

(marker_op) @keyword.operator

; options
(option) @variable.parameter

"=" @operator

; punctuation
[
  "["
  "]"
  "("
  ")"
] @punctuation.bracket

[
  ","
  ";"
  "@"
] @punctuation.delimiter

[
  "${"
  "}"
] @punctuation.special

; misc
(env_var) @constant

(quoted_string) @string

(linebreak) @character.special

(comment) @comment @spell
