(number) @number

(string) @string

[
  "("
  ")"
  "["
  "]"
] @punctuation.bracket

[
  (coreTerminator)
  (seriesTerminator)
] @punctuation.delimiter

(rune) @operator

(term) @constant

(aura) @type.builtin

(lineComment) @comment @spell

(boolean) @boolean

(date) @string.special

(mold) @string.special.symbol

((mold) @type.builtin
  (#any-of? @type.builtin "?" "^" "*"))

(specialIndex) @number

(lark) @operator

(fullContext) @string.special.symbol
