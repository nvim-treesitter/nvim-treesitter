(position) @number

[
  "-"
  ":"
] @punctuation.delimiter

"•" @punctuation.special

(field_name) @variable.member

(kind) @variable

[
  (error)
  "MISSING"
] @keyword

[
  (string)
  (text)
] @string

(escape) @string.escape
