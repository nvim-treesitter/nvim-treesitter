(metadata) @comment

(comment) @comment @spell

[
  "{"
  "}"
] @punctuation.bracket

"%" @punctuation.delimiter

(ingredient
  "@" @punctuation.special
  (name)? @string.special.symbol
  (amount
    (quantity)? @number
    (units)? @constant)?)

(timer
  "~" @punctuation.special
  (name)? @string.special.symbol
  (amount
    (quantity)? @number
    (units)? @constant)?)

(cookware
  "#" @punctuation.special
  (name)? @string.special.symbol
  (amount
    (quantity)? @number
    (units)? @constant)?)
