; Namespaces
[
  "re2c"
  "local"
  "rules"
] @module

; Includes
[
  "!use"
  "!include"
] @keyword.import

; Keywords
[
  "max"
  "maxnmatch"
  "mtags"
  "stags"
  "header"
  "getstate"
] @keyword

; Constants
[
  "ignore"
  "substitute"
  "fail"
  "default"
  "custom"
  "match-empty"
  "match-none"
  "error"
  "functions"
  "free-form"
] @constant.builtin

(linedir) @keyword.directive

; Operators
[
  "="
  "/"
  "|"
  "\\"
  "^"
  "*"
  "+"
  "?"
] @operator

; Wildcards
[
  "."
  (default)
] @character.special

(condition
  (any) @character.special)

(end_of_input) @constant.macro

(field_expression
  "." @punctuation.delimiter)

; Names
(name) @type

(block_name) @constant

(label) @label

[
  "flags"
  "define"
  "cond"
  "label"
  "variable"
  "yych"
  "state"
  "yybm"
  "cgoto"
  "api"
  "tags"
  "indent"
  "yyfill"
  "eof"
  "sentinel"
  "condprefix"
  "condenumprefix"
  "startlabel"
  "posix-captures"
  "format"
  "separator"
  (option_name)
] @property

(set_header
  "header" @property)

((option_name) @constant.macro
  (#lua-match? @constant.macro "^YY"))

(field_expression
  argument: (identifier) @variable)

(field_identifier) @variable.member

; Literals
(regex) @string.regexp

[
  (dstring) ; case   sensitive
  (sstring) ; case insensitive
] @string

[
  (quote)
  (ctrl_code)
  (code_unit)
] @string.escape

(number) @number

[
  "on"
  "off"
] @boolean

[
  (stag)
  (mtag)
] @property

; Configurations
(define
  option: (option_name) @_yy
  value: (dstring) @type
  (#eq? @_yy "YYCTYPE")
  (#offset! @type 0 1 0 -1))

(set_header
  value: (dstring) @string.special.path)

; Punctuation
[
  ":"
  ";"
  ","
  "-"
  "->"
  "=>"
  ":=>"
] @punctuation.delimiter

[
  "{"
  "}"
  "["
  "]"
  "("
  ")"
  "<"
  ">"
] @punctuation.bracket

(repetition
  (limits
    [
      "{"
      "}"
    ] @punctuation.bracket))

[
  "!"
  "@"
  "#"
] @punctuation.special

; Comments and error
[
  (comment)
  (ignore_block)
] @comment @spell
