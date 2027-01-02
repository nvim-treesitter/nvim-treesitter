[
  "="
  "+"
  "-"
  "*"
  "/"
  "%"
  "+="
  "-="
  "*="
  "/="
  "%="
  "=="
  "!="
  "<"
  ">"
  "<="
  ">="
  ".."
  "..="
  (null_check)
  "^"
  "^="
] @operator

[
  "let"
  "as"
] @keyword

[
  "and"
  "not"
  "or"
] @keyword.operator

[
  "return"
  "yield"
] @keyword.return

[
  "if"
  "then"
  "else"
  "else if"
  "match"
  "switch"
] @keyword.conditional

[
  (break)
  (continue)
  "for"
  "in"
  "loop"
  "until"
  "while"
] @keyword.repeat

[
  "throw"
  "try"
  "catch"
  "finally"
] @keyword.exception

[
  "export"
  "from"
  "import"
] @keyword.import

(import_item
  "as" @keyword.import)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
  "|"
] @punctuation.bracket

(interpolation
  [
    "{"
    "}"
  ] @punctuation.special)

(import
  "*" @character.special)

(identifier) @variable

(import_module
  (identifier) @module)

(import_item
  (identifier) @module)

(lookup
  "." @punctuation.delimiter)

(lookup
  (identifier) @variable.member)

(chain
  start: (identifier) @function.call
  .
  (call_args))

(chain
  (lookup
    (identifier) @function.method.call)
  .
  (call_args))

; calls without parentheses
(call
  .
  (identifier) @function.call)

(call
  .
  (chain
    (lookup
      (identifier) @function.method.call) .))

[
  (true)
  (false)
] @boolean

(comment) @comment @spell

"debug" @keyword.debug

(string) @string

"->" @punctuation.delimiter

(fill_char) @character.special

(alignment
  _ @character.special)

(escape) @string.escape

(null) @constant.builtin

(number) @number

(meta) @keyword.directive

(meta
  name: (identifier) @variable.member)

(entry_inline
  key: (identifier) @property)

(entry_block
  key: (identifier) @property)

(self) @variable.builtin

(arg
  [
    (identifier) @variable.parameter
    (variable
      (identifier) @variable.parameter)
  ])

(arg
  (map
    (variable
      (identifier) @variable.parameter)))

(ellipsis) @punctuation.special

(type
  _ @type)

(type
  "?" @operator)
