; Punctuation
[
  "%["
  "@["
  "~["
  "*["
  "]"
  "("
  ")"
] @punctuation.bracket

"," @punctuation.delimiter

eq: _ @operator

([
  "\""
  "'"
] @punctuation.special
  (#set! conceal ""))

"%" @character.special

[
  "?"
  "#"
] @punctuation.special

; Entities
(intent) @module

(slot) @type

(variation) @attribute

(alias) @keyword.directive

(number) @number

(argument
  key: (string) @property
  value: (string) @string)

(escape) @string.escape

; Import
"import" @keyword.import

(file) @string.special.path

; Text
(word) @spell

; Comment
(comment) @comment @spell
