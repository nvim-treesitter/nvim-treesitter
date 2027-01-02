; Keywords, punctuation and operators
[
  "="
  "^^"
  "||"
  "&&"
  "+"
  "-"
  "*"
  "/"
  "%"
  "|"
  "^"
  "=="
  "!="
  ">"
  ">="
  "<="
  "<"
  "<<"
  ">>"
  ".."
  "--"
  "++"
  "~"
  "!"
  "&"
  "-="
  "+="
  "*="
  "/="
  "%="
  "|="
  "&="
  "^="
  ">>="
  "<<="
] @operator

[
  "("
  ")"
  "{"
  "}"
  "["
  "]"
] @punctuation.bracket

[
  ","
  "."
  "->"
] @punctuation.delimiter

[
  "enum"
  "struct"
  "union"
] @keyword.type

"sizeof" @keyword.operator

[
  "const"
  "volatile"
] @keyword.modifier

; Operators in comma and conditional HLL expressions
(hll_comma_expression
  "," @operator)

(hll_conditional_expression
  [
    "?"
    ":"
  ] @keyword.conditional.ternary)

; Prefixes of formats and options
(format_expression
  "%" @punctuation.special)

(option_expression
  "/" @punctuation.special)

; Strings and others literal types
(access_class) @constant.builtin

[
  (address)
  (bitmask)
  (file_handle)
  (integer)
  (hll_number_literal)
] @number

[
  (float)
  (frequency)
  (percentage)
  (time)
] @number.float

[
  (string)
  (hll_string_literal)
] @string

(hll_escape_sequence) @string.escape

(path) @string.special.path

[
  (character)
  (hll_char_literal)
] @character

; Types in HLL expressions
[
  (hll_type_identifier)
  (hll_type_descriptor)
] @type

(hll_type_qualifier) @keyword.modifier

(hll_primitive_type) @type.builtin

; HLL variables
(identifier) @variable

(hll_field_identifier) @variable.member

; HLL expressions
(hll_call_expression
  function: (identifier) @function.call)

(hll_call_expression
  function: (hll_field_expression
    field: (hll_field_identifier) @function.method.call))

; Commands
(command_expression
  command: (identifier) @keyword)

(macro_definition
  command: (identifier) @keyword)

(call_expression
  function: (identifier) @function.builtin)

; Returns
((command_expression
  command: (identifier) @keyword.return)
  (#any-of? @keyword.return "END" "end" "ENDDO" "enddo"))

((command_expression
  command: (identifier) @keyword.return)
  (#lua-match? @keyword.return "^[rR][eE][tT][uU][rR][nN]$"))

; Subroutine calls
(subroutine_call_expression
  command: (identifier) @keyword
  subroutine: (identifier) @function.call)

; Variables, constants and labels
[
  (macro)
  (symbol)
] @variable

(macro
  "&" @punctuation.special)

(argument_list
  (identifier) @constant.builtin)

((argument_list
  (identifier) @constant.builtin)
  (#lua-match? @constant.builtin "^[%%/][%l%u][%l%u%d.]*$"))

; machines, programs and modules: `\\\machine`, `\\\machine\\program\module`
((symbol) @module
  (#lua-match? @module "^\\\\\\[^\\]*\\?\\?[^\\]*\\?[^\\]*$"))

; programs and modules: `\\program`, `\\program\module`
((symbol) @module
  (#lua-match? @module "^\\\\[^\\]+\\?[^\\]*$"))

((command_expression
  command: (identifier) @keyword
  arguments: (argument_list
    .
    (identifier) @label))
  (#lua-match? @keyword "^[gG][oO][tT][oO]$"))

(labeled_expression
  label: (identifier) @label)

(option_expression
  (identifier) @constant.builtin)

(format_expression
  (identifier) @constant.builtin)

; Subroutine blocks
(subroutine_block
  command: (identifier) @keyword.function
  subroutine: (identifier) @function)

(labeled_expression
  label: (identifier) @function
  (block))

; Parameter declarations
(parameter_declaration
  command: (identifier) @keyword
  (identifier)? @constant.builtin
  macro: (macro) @variable.parameter)

; Control flow
(if_block
  command: (identifier) @keyword.conditional)

(elif_block
  command: (identifier) @keyword.conditional)

(else_block
  command: (identifier) @keyword.conditional)

(while_block
  command: (identifier) @keyword.repeat)

(repeat_block
  command: (identifier) @keyword.repeat)

(comment) @comment @spell
