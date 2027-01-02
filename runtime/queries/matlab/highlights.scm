; Keywords
[
  "arguments"
  "end"
  "enumeration"
  "events"
  "global"
  "methods"
  "persistent"
  "properties"
  "get."
  "set."
] @keyword

(class_definition
  [
    "classdef"
    "end"
  ] @keyword.type)

; Conditionals
(if_statement
  [
    "if"
    "end"
  ] @keyword.conditional)

(elseif_clause
  "elseif" @keyword.conditional)

(else_clause
  "else" @keyword.conditional)

(switch_statement
  [
    "switch"
    "end"
  ] @keyword.conditional)

(case_clause
  "case" @keyword.conditional)

(otherwise_clause
  "otherwise" @keyword.conditional)

(break_statement) @keyword.repeat

; Repeats
(for_statement
  [
    "for"
    "parfor"
    "end"
  ] @keyword.repeat)

(while_statement
  [
    "while"
    "end"
  ] @keyword.repeat)

(continue_statement) @keyword.repeat

; Parallel blocks
(spmd_statement
  [
    "spmd"
    "end"
  ] @keyword.coroutine)

; Exceptions
(try_statement
  [
    "try"
    "end"
  ] @keyword.exception)

(catch_clause
  "catch" @keyword.exception)

; Variables
(identifier) @variable

(ignored_argument
  "~" @character.special)

; Fields/Properties
(field_expression
  field: (identifier) @variable.member)

(superclass
  "."
  (identifier) @variable.member)

(property_name
  "."
  (identifier) @variable.member)

(property
  name: (identifier) @variable.member)

; Types
((identifier) @type
  (#lua-match? @type "^_*[A-Z][a-zA-Z0-9_]+$"))

((identifier) @constant
  (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$"))

(class_definition
  name: (identifier) @type)

(superclasses
  (property_name
    (identifier) @type .))

(superclass
  "."
  .
  (identifier) @type .)

; Constants
; After the pattern for types, since these names can have the same case
(enum
  .
  (identifier) @constant)

(events
  (identifier) @constant)

(attribute
  (identifier) @constant)

(attributes
  (identifier) @constant)

; Functions
; A capture followed by an optional node keeps the match pending (and all later captures
; waiting) until the parent ends, so the optional part is a separate pattern.
(function_definition
  "function" @keyword.function
  name: (identifier) @function)

(function_definition
  [
    "end"
    "endfunction"
  ] @keyword.function)

(function_signature
  name: (identifier) @function)

(methods
  (function_definition
    name: (identifier) @function.method))

(methods
  (function_signature
    name: (identifier) @function.method))

(function_call
  name: (identifier) @function.call)

(field_expression
  field: (function_call
    name: (identifier) @function.method.call))

(handle_operator
  (identifier) @function.call)

(validation_functions
  (identifier) @function.call)

(command
  (command_name) @function.call)

((command_name) @keyword.import
  (#eq? @keyword.import "import"))

(command_argument) @string

((command_argument) @variable.parameter
  (#lua-match? @variable.parameter "^%-"))

(return_statement) @keyword.return

; Parameters
(function_arguments
  (identifier) @variable.parameter)

; Punctuation
[
  ";"
  ","
  "."
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

; Operators
[
  "+"
  ".+"
  "-"
  ".*"
  "*"
  "/"
  "./"
  "\\"
  ".\\"
  "^"
  ".^"
  "|"
  "&"
  "?"
  "@"
  "<"
  "<="
  ">"
  ">="
  "=="
  "~="
  "="
  "&&"
  "||"
  ":"
] @operator

(lambda
  "@" @keyword.function)

(not_operator
  "~" @operator)

(postfix_operator
  [
    "'"
    ".'"
  ] @operator)

; Literals
(string) @string

(escape_sequence) @string.escape

(formatting_sequence) @string.special

(number) @number

((identifier) @boolean
  (#any-of? @boolean "true" "false"))

; Comments
(comment) @comment @spell

(line_continuation) @punctuation.special

((comment) @keyword.directive
  (#lua-match? @keyword.directive "^%%%% "))
