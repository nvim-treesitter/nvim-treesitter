[
  "Show"
  "Hide"
  "Minimal"
  (continue)
] @keyword

[
  "Import"
  "Optional"
] @keyword.import

(condition
  (name) @keyword.conditional)

(action
  (name) @keyword)

(operator) @operator

(string) @string

(file) @string.special.path

[
  (quality)
  (rarity)
  (influence)
  (colour)
  (shape)
] @constant.builtin

(sockets) @variable.builtin

(number) @number

(boolean) @boolean

[
  (disable)
  "Temp"
] @constant

(comment) @comment @spell

"\"" @punctuation.delimiter

; conceal unnecessary quotes
("\"" @conceal
  (#not-has-parent? @conceal string file)
  (#set! conceal ""))
