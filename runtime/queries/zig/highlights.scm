; Variables
(identifier) @variable

; Parameters
(parameter
  name: (identifier) @variable.parameter)

(payload
  (identifier) @variable.parameter)

; Types
((identifier) @type
  (#lua-match? @type "^_*[A-Z]"))

(variable_declaration
  name: (identifier) @type
  value: [
    (struct_declaration)
    (enum_declaration)
    (union_declaration)
    (opaque_declaration)
  ])

[
  (builtin_type)
  "anyframe"
] @type.builtin

; Constants
((identifier) @constant
  (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$"))

[
  "null"
  "unreachable"
  "undefined"
] @constant.builtin

(field_expression
  .
  member: (identifier) @constant)

; Labels
(block_label
  (identifier) @label)

(break_label
  (identifier) @label)

; Fields
(field_initializer
  name: (identifier) @variable.member)

(field_expression
  (_)
  member: (identifier) @variable.member)

(container_field
  name: (identifier) @variable.member)

(enum_declaration
  (container_field
    name: (identifier) @constant))

(error_set_declaration
  (identifier) @constant)

(error_type
  (identifier) @constant)

; Names in type positions
(variable_declaration
  type: [
    (identifier) @type
    (field_expression
      member: (identifier) @type)
  ])

(container_field
  type: [
    (identifier) @type
    (field_expression
      member: (identifier) @type)
  ])

(parameter
  type: [
    (identifier) @type
    (field_expression
      member: (identifier) @type)
  ])

(function_declaration
  type: [
    (identifier) @type
    (field_expression
      member: (identifier) @type)
  ])

(function_signature
  type: [
    (identifier) @type
    (field_expression
      member: (identifier) @type)
  ])

(pointer_type
  type: [
    (identifier) @type
    (field_expression
      member: (identifier) @type)
  ])

(slice_type
  type: [
    (identifier) @type
    (field_expression
      member: (identifier) @type)
  ])

(array_type
  type: [
    (identifier) @type
    (field_expression
      member: (identifier) @type)
  ])

(error_union_type
  error: [
    (identifier) @type
    (field_expression
      member: (identifier) @type)
  ])

(error_union_type
  ok: [
    (identifier) @type
    (field_expression
      member: (identifier) @type)
  ])

(struct_initializer
  type: [
    (identifier) @type
    (field_expression
      member: (identifier) @type)
  ])

(nullable_type
  [
    (identifier) @type
    (field_expression
      member: (identifier) @type)
  ])

; Functions
(builtin_identifier) @function.builtin

(call_expression
  function: (identifier) @function.call)

(call_expression
  function: (field_expression
    member: (identifier) @function.method.call))

(function_declaration
  name: (identifier) @function)

[
  (struct_declaration
    (function_declaration
      name: (identifier) @function.method))
  (enum_declaration
    (function_declaration
      name: (identifier) @function.method))
  (union_declaration
    (function_declaration
      name: (identifier) @function.method))
  (opaque_declaration
    (function_declaration
      name: (identifier) @function.method))
]

; Modules
((builtin_identifier) @keyword.import
  (#any-of? @keyword.import "@import" "@cImport"))

(variable_declaration
  name: (identifier) @module
  value: (builtin_function
    (builtin_identifier) @keyword.import
    (#any-of? @keyword.import "@import" "@cImport")))

; Builtins
((identifier) @character.special
  (#eq? @character.special "_"))

(parameter
  name: (identifier) @variable.parameter.builtin
  (#eq? @variable.parameter.builtin "_"))

(calling_convention
  (identifier) @constant.builtin)

; Keywords
[
  "asm"
  "defer"
  "errdefer"
  "test"
  "error"
  "const"
  "var"
] @keyword

(pointer_type
  "const" @keyword.modifier)

(slice_type
  "const" @keyword.modifier)

[
  "struct"
  "union"
  "enum"
  "opaque"
] @keyword.type

(error_set_declaration
  "error" @keyword.type)

[
  "async"
  "await"
  "suspend"
  "nosuspend"
  "resume"
] @keyword.coroutine

"fn" @keyword.function

[
  "and"
  "or"
  "orelse"
] @keyword.operator

"return" @keyword.return

[
  "if"
  "else"
  "switch"
] @keyword.conditional

[
  "for"
  "while"
  "break"
  "continue"
] @keyword.repeat

"usingnamespace" @keyword.import

[
  "try"
  "catch"
] @keyword.exception

[
  "volatile"
  "allowzero"
  "noalias"
  "addrspace"
  "align"
  "callconv"
  "linksection"
  "pub"
  "inline"
  "noinline"
  "extern"
  "export"
  "comptime"
  "packed"
  "bitpack"
  "threadlocal"
  "c" ; [*c]T
] @keyword.modifier

; Operator
[
  "="
  "*="
  "*%="
  "*|="
  "/="
  "%="
  "+="
  "+%="
  "+|="
  "-="
  "-%="
  "-|="
  "<<="
  "<<|="
  ">>="
  "&="
  "^="
  "|="
  "!"
  "~"
  "-"
  "-%"
  "&"
  "=="
  "!="
  ">"
  ">="
  "<="
  "<"
  "^"
  "|"
  "<<"
  ">>"
  "<<|"
  "+"
  "++"
  "+%"
  "+|"
  "-|"
  "*"
  "/"
  "%"
  "**"
  "*%"
  "*|"
  "||"
  ".*"
  ".?"
  "?"
  ".."
] @operator

; Literals
(character) @character

([
  (string)
  (multiline_string)
] @string
  (#set! "priority" 95))

(multiline_string
  "\\\\" @punctuation.special)

(integer) @number

(float) @number.float

(boolean) @boolean

(escape_sequence) @string.escape

; Punctuation
"..." @punctuation.special

(switch_case
  "..." @operator)

[
  "["
  "]"
  "("
  ")"
  "{"
  "}"
] @punctuation.bracket

[
  ";"
  "."
  ","
  ":"
  "->"
  "=>"
] @punctuation.delimiter

(payload
  "|" @punctuation.bracket)

; Comments
(comment) @comment @spell

((comment) @comment.documentation
  (#lua-match? @comment.documentation "^//[!/]")
  (#not-lua-match? @comment.documentation "^////"))
