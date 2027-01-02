; Fallback for the more specific patterns below
(identifier) @variable

; Built-ins {{{
(type_identifier) @type

((type_identifier) @type.builtin
  (#any-of? @type.builtin "int" "string" "Object"))

(type_declaration
  name: (identifier) @type.definition)

(class_declaration
  name: (identifier) @type.definition)

((identifier) @variable.builtin
  (#eq? @variable.builtin "self"))

; }}}
; Keywords {{{
[
  "function"
  "primitive"
  "method"
] @keyword.function

[
  "do"
  "for"
  "to"
  "while"
  (break_expression)
] @keyword.repeat

[
  "new"
  "_cast"
] @keyword.operator

"import" @keyword.import

[
  "array"
  "end"
  "in"
  "let"
  "of"
  "var"
  "extends"
  "_chunks"
  "_exp"
  "_lvalue"
  "_namety"
] @keyword

[
  "if"
  "then"
  "else"
] @keyword.conditional

[
  "class"
  "type"
] @keyword.type

; }}}
; Operators {{{
(operator) @operator

[
  ","
  ";"
  ":"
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

; }}}
; Functions and methods {{{
(function_call
  function: (identifier) @function.call)

((function_call
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin
    "chr" "concat" "exit" "flush" "getchar" "not" "ord" "print" "print_err" "print_int" "size"
    "strcmp" "streq" "substring"))

(function_declaration
  name: (identifier) @function)

(primitive_declaration
  name: (identifier) @function)

(method_call
  method: (identifier) @function.method.call)

(method_declaration
  name: (identifier) @function.method)

(parameters
  name: (identifier) @variable.parameter)

; }}}
; Literals {{{
(nil_literal) @constant.builtin

(integer_literal) @number

(string_literal) @string

(escape_sequence) @string.escape

; }}}
; Misc {{{
(comment) @comment @spell

(field_identifier) @variable.member

; }}}
; vim: sw=2 foldmethod=marker
