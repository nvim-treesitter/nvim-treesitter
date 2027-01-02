; ---
; keywords
[
  "let"
  "mut"
  "const"
  "alias"
  "export-env"
] @keyword

[
  "if"
  "else"
  "match"
] @keyword.conditional

[
  "loop"
  "while"
  "for"
] @keyword.repeat

[
  "def"
  "extern"
] @keyword.function

[
  "try"
  "catch"
  "finally"
] @keyword.exception

"use" @keyword.import

[
  "module"
  "type"
] @keyword.type

"export" @keyword.modifier

(decl_use
  "export" @keyword.import)

(decl_use
  module: (unquoted) @module)

((decl_use
  module: (unquoted) @string.special.path)
  (#lua-match? @string.special.path "%.nu$"))

; ---
; literals
(val_number) @number

(val_duration
  unit: _ @number)

(val_filesize
  unit: _ @number)

(val_binary
  [
    "0b"
    "0o"
    "0x"
  ] @number
  digit: [
    "," @punctuation.delimiter
    (hex_digit) @number
  ]) @number

(val_bool) @boolean

(val_nothing) @constant.builtin

(val_string) @string

file_path: (val_string) @string.special.path

(val_date) @string.special

(inter_escape_sequence) @string.escape

(escape_sequence) @string.escape

(val_interpolated
  [
    "$\""
    "$'"
    "\""
    "'"
  ] @string)

(unescaped_interpolated_content) @string

(escaped_interpolated_content) @string

; ---
; operators
[
  "+"
  "-"
  "*"
  "/"
  "//"
  "++"
  "**"
  "=="
  "!="
  "<"
  "<="
  ">"
  ">="
  "=~"
  "!~"
  "="
  "+="
  "-="
  "*="
  "/="
  "++="
  ".."
  "..="
  "..<"
  "|"
  "o>"
  "out>"
  "e>"
  "err>"
  "e+o>"
  "err+out>"
  "o+e>"
  "out+err>"
  "o>>"
  "out>>"
  "e>>"
  "err>>"
  "e+o>>"
  "err+out>>"
  "o+e>>"
  "out+err>>"
  "e>|"
  "err>|"
  "e+o>|"
  "err+out>|"
  "o+e>|"
  "out+err>|"
  "o>|"
  "out>|"
] @operator

[
  "mod"
  "and"
  "or"
  "xor"
  "bit-or"
  "bit-xor"
  "bit-and"
  "bit-shl"
  "bit-shr"
  "in"
  "not-in"
  "has"
  "not-has"
  "starts-with"
  "ends-with"
  "not"
  "not-starts-with"
  "not-ends-with"
  "like"
  "not-like"
] @keyword.operator

(ctrl_for
  "in" @keyword.repeat)

; ---
; punctuation
[
  ","
  ";"
  ":"
  "=>"
] @punctuation.delimiter

(long_flag
  "=" @punctuation.delimiter)

(short_flag
  "=" @punctuation.delimiter)

(param_rest
  "..." @punctuation.special)

(param_value
  "=" @punctuation.delimiter)

(param_completer
  "@" @punctuation.delimiter)

(param_opt
  "?" @punctuation.special)

(returns
  "->" @punctuation.delimiter)

[
  "("
  ")"
  "{"
  "}"
  "["
  "]"
  "<"
  ">"
  "...["
  "...("
  "...{"
] @punctuation.bracket

(parameter_pipes
  "|" @punctuation.bracket)

(expr_interpolated
  [
    "("
    ")"
  ] @punctuation.special)

key: (identifier) @property

; ---
; identifiers
(param_rest
  name: (_) @variable.parameter)

(param_opt
  name: (_) @variable.parameter)

(parameter
  param_name: (_) @variable.parameter)

(param_completer
  (cmd_identifier) @string)

(attribute
  "@" @attribute)

(attribute_identifier) @attribute

[
  (long_flag_identifier)
  (param_short_flag_identifier)
  (short_flag_identifier)
] @variable.parameter

(param_long_flag
  "--" @variable.parameter)

(long_flag
  "--" @variable.parameter)

(param_short_flag
  "-" @variable.parameter)

(short_flag
  "-" @variable.parameter)

(scope_pattern
  (wild_card
    "*" @character.special))

(cmd_identifier) @function

(command
  head: (cmd_identifier) @function.call)

; generated with Nu 0.108.0
; > help commands
;   | where $it.command_type == built-in and $it.category != core
;   | each {$'"($in.name | split row " " | $in.0)"'}
;   | uniq
;   | str join ' '
(command
  head: [
    (cmd_identifier) @function.builtin
    (#any-of? @function.builtin
      "all" "ansi" "any" "append" "ast" "bits" "bytes" "cal" "cd" "char" "chunk-by" "chunks" "clear"
      "collect" "columns" "compact" "complete" "config" "cp" "date" "debug" "decode" "default"
      "detect" "drop" "du" "each" "encode" "enumerate" "every" "exec" "exit" "explain" "explore"
      "fill" "filter" "find" "first" "flatten" "format" "from" "generate" "get" "glob" "grid"
      "group-by" "hash" "headers" "histogram" "history" "http" "input" "insert" "inspect"
      "interleave" "into" "is-empty" "is-not-empty" "is-terminal" "items" "job" "join" "keybindings"
      "kill" "last" "length" "let-env" "lines" "load-env" "ls" "math" "merge" "metadata" "mkdir"
      "mktemp" "move" "mv" "nu-check" "nu-highlight" "open" "panic" "par-each" "parse" "path"
      "plugin" "port" "prepend" "print" "ps" "query" "random" "reduce" "reject" "rename" "reverse"
      "rm" "roll" "rotate" "run-external" "save" "schema" "select" "seq" "shuffle" "skip" "sleep"
      "slice" "sort" "sort-by" "split" "start" "stor" "str" "sys" "table" "take" "tee" "term"
      "timeit" "to" "touch" "transpose" "tutor" "ulimit" "uname" "uniq" "uniq-by" "update" "upsert"
      "url" "values" "version" "view" "watch" "which" "whoami" "window" "with-env" "wrap" "zip")
  ])

(command
  head: (cmd_identifier) @keyword
  (#any-of? @keyword "do" "hide" "hide-env"))

(command
  head: (cmd_identifier) @keyword.import
  (#any-of? @keyword.import "source" "source-env"))

(command
  head: (cmd_identifier) @_cmd
  .
  arg_str: (val_string) @string.special.path
  (#any-of? @_cmd "source" "source-env")
  (#lua-match? @string.special.path "^[^\"'`]"))

(command
  head: (cmd_identifier) @keyword.repeat
  (#any-of? @keyword.repeat "break" "continue"))

(command
  head: (cmd_identifier) @keyword.return
  (#eq? @keyword.return "return"))

(command
  head: (cmd_identifier) @keyword
  .
  arg_str: (val_string) @keyword.import
  (#eq? @keyword "overlay"))

(command
  head: (cmd_identifier) @keyword.exception
  (#eq? @keyword.exception "error"))

(command
  head: (cmd_identifier) @_cmd
  .
  arg_str: (val_string) @keyword.exception
  (#eq? @_cmd "error")
  (#eq? @keyword.exception "make"))

(command
  head: (cmd_identifier) @_cmd
  arg_str: (val_string) @keyword.import
  (#eq? @_cmd "overlay")
  (#eq? @keyword.import "as"))

(command
  "^" @punctuation.special
  head: (_) @function.call)

"where" @function.builtin

(path
  "." @punctuation.delimiter) @variable.member

(path
  [
    "?"
    "!"
  ] @punctuation.special)

(stmt_let
  (identifier) @variable)

(val_variable
  "$"? @punctuation.special
  "...$"? @punctuation.special
  [
    (identifier) @variable
    "in" @variable.parameter.builtin
    "nu" @variable.builtin
    "env" @variable.builtin
  ])

; ---
; types
(flat_type) @type.builtin

name: (flat_type) @type

(list_type
  "list" @type.builtin)

(collection_type
  [
    "record"
    "table"
  ] @type.builtin)

(collection_type
  key: (_) @variable.member)

(composite_type
  "oneof" @type.builtin)

(shebang) @keyword.directive

(comment) @comment @spell

((comment)+ @comment.documentation @spell
  .
  (decl_def))

(parameter
  (comment) @comment.documentation @spell)
