; Regular expressions
(regexp_name) @variable

(eof) @constant.builtin

(any) @character.special

(character) @character

(string) @string

(escape_sequence) @string.escape

(character_set
  "^" @punctuation.special)

(character_range
  "-" @punctuation.delimiter)

(regexp_difference
  "#" @operator)

(regexp_repetition
  [
    "?"
    "*"
    "+"
  ] @operator)

(regexp_alternative
  "|" @operator)

; Rules
(lexer_entry_name) @function

(lexer_argument) @variable.parameter

(lexer_entry
  "=" @operator)

(lexer_entry
  "|" @punctuation.delimiter)

; keywords
[
  "and"
  "as"
  "let"
  "parse"
  "refill"
  "shortest"
] @keyword

"rule" @keyword.function

; Punctuation
[
  "["
  "]"
  "("
  ")"
  "{"
  "}"
] @punctuation.bracket

; Misc
(comment) @comment @spell
