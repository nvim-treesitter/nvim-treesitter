; Includes
(include
  "~" @keyword.import) @string.special.path

; Variables
(identifier) @variable

; Macros
(macro
  "%"
  (identifier) @function.macro)

((identifier) @function.macro
  (#lua-match? @function.macro "^[a-z]?[0-9]*[A-Z-_]+$"))

(rune
  .
  rune_start: (rune_char
    ",")
  .
  (identifier) @function.call)

(rune
  .
  rune_start: (rune_char
    ";")
  .
  (identifier) @function.call)

((identifier) @function.call
  (#lua-match? @function.call "^:"))

; Instructions
(opcode) @function.builtin

; Labels
(label
  "@" @punctuation.special
  (identifier) @function)

(sublabel_reference
  (identifier) @module
  "/" @punctuation.delimiter
  (identifier) @label)

; Literals
(raw_ascii) @string

(hex_literal
  "#" @punctuation.special
  (hex_lit_value) @number)

(number) @number

; Punctuation
[
  "{"
  "}"
] @punctuation.bracket

[
  "["
  "]"
] @punctuation.bracket

[
  "%"
  "|"
  "$"
  ","
  "_"
  "."
  "-"
  ";"
  "="
  "!"
  "?"
  "&"
] @punctuation.special

; Comments
(comment) @comment @spell
