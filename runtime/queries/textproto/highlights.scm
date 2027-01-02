(string) @string

(field_name) @property

(comment) @comment @spell

(number) @number

"-" @operator

[
  ":"
  ";"
  ","
  "."
  "/"
] @punctuation.delimiter

(string_escape) @string.escape

; Enum values
(scalar_value
  (identifier) @constant)

(scalar_value
  (identifier) @boolean
  (#any-of? @boolean "true" "True" "t" "false" "False" "f"))

(scalar_value
  (identifier) @number.float
  (#any-of? @number.float "inf" "infinity" "nan"))

; "-inf" and "-nan"
(signed_identifier) @number.float

[
  (open_squiggly)
  (close_squiggly)
  (open_square)
  (close_square)
  (open_arrow)
  (close_arrow)
] @punctuation.bracket
