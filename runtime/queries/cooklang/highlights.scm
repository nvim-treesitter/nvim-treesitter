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
    (units)? @number)?)

(timer
  "~" @punctuation.special
  (name)? @string.special.symbol
  (amount
    (quantity)? @number
    (units)? @number)?)

(cookware
  "#" @punctuation.special
  (name)? @string.special.symbol
  (amount
    (quantity)? @number
    (units)? @number)?)
