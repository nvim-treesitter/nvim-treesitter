[
  (block_comment)
  (comment)
  (note)
  (test)
] @comment @spell

[
  (quantity)
  (negative_quantity)
] @number

[
  (date)
  (effective_date)
  (time)
  (interval)
] @string.special

(commodity) @markup.raw

(option) @variable.parameter

(option_value) @string

(filename) @string.special.path

(account) @variable.member

"include" @keyword.import

"def" @keyword.function

[
  "account"
  "alias"
  "check"
  "commodity"
  "comment"
  "default"
  "end"
  "eval"
  "format"
  "nomarket"
  "note"
  "payee"
  "test"
  "A"
  "Y"
  "N"
  "D"
  "C"
  "P"
] @keyword

(check_in
  [
    "i"
    "I"
  ] @keyword)

(check_out
  [
    "o"
    "O"
  ] @keyword)

"assert" @keyword.debug
