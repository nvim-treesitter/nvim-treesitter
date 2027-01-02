; Literals
(string) @string

(escape_sequence) @string.escape

(hex_blob) @string

(hex_blob
  "x" @character.special)

(esc_blob) @string

(esc_blob
  "b" @character.special)

(datetime) @string.special

(datetime
  "d" @character.special)

(_
  key: (_) @property)

(number) @number

(float) @number.float

(boolean) @boolean

(null) @constant.builtin

; Punctuation
[
  ","
  ":"
] @punctuation.delimiter

[
  "{"
  "}"
] @punctuation.bracket

[
  "["
  "]"
] @punctuation.bracket

[
  "<"
  ">"
] @punctuation.bracket

("\"" @string
  (#set! conceal ""))

; Comments
(comment) @comment @spell
