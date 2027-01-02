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

(import
  (file) @string)

[
  (quality)
  (rarity)
  (influence)
  (colour)
  (shape)
  (sockets)
  (disable)
  "Temp"
] @constant.builtin

(number) @number

(boolean) @boolean

(comment) @comment @spell

"\"" @punctuation.delimiter

; conceal unnecessary quotes
("\"" @conceal
  (#not-has-parent? @conceal string file)
  (#set! conceal ""))
