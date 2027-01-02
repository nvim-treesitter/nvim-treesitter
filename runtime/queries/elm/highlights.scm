[
  (line_comment)
  (block_comment)
] @comment @spell

((block_comment) @comment.documentation
  (#lua-match? @comment.documentation "^{[-]|[^|]"))

; Keywords
;---------
[
  "if"
  "then"
  "else"
  (case)
  (of)
] @keyword.conditional

[
  "let"
  "in"
  (as)
  (port)
  (alias)
  (infix)
] @keyword

[
  (module)
  (type)
] @keyword.type

[
  (import)
  (exposing)
] @keyword.import

(as_clause
  (as) @keyword.import)

(module_declaration
  (port) @keyword.modifier)

(port_annotation
  (port) @keyword.function)

; Punctuation
;------------
(double_dot) @character.special

[
  ","
  "|"
  (dot)
  (colon)
  (arrow)
] @punctuation.delimiter

[
  "("
  ")"
  "{"
  "}"
  "["
  "]"
] @punctuation.bracket

; Variables
;----------
(value_qid
  (lower_case_identifier) @variable)

(value_declaration
  (function_declaration_left
    (lower_case_identifier) @variable))

(type_annotation
  (lower_case_identifier) @variable)

(port_annotation
  (lower_case_identifier) @variable)

(anything_pattern
  (underscore) @character.special)

(record_base_identifier
  (lower_case_identifier) @variable)

(lower_pattern
  (lower_case_identifier) @variable)

(exposed_value
  (lower_case_identifier) @variable)

(value_qid
  ((dot)
    (lower_case_identifier) @variable.member))

(field_access_expr
  ((dot)
    (lower_case_identifier) @variable.member))

(function_declaration_left
  (anything_pattern
    (underscore) @character.special))

(function_declaration_left
  (lower_pattern
    (lower_case_identifier) @variable.parameter))

(anonymous_function_expr
  param: (pattern
    (lower_pattern
      (lower_case_identifier) @variable.parameter)))

(record_pattern
  (lower_pattern
    (lower_case_identifier) @variable.member))

; Functions
;----------
(value_declaration
  functionDeclarationLeft: (function_declaration_left
    (lower_case_identifier) @function
    (pattern)))

(value_declaration
  functionDeclarationLeft: (function_declaration_left
    (lower_case_identifier) @function
    pattern: (_)))

(value_declaration
  functionDeclarationLeft: (function_declaration_left
    (lower_case_identifier) @function)
  body: (anonymous_function_expr))

(type_annotation
  name: (lower_case_identifier) @function
  typeExpression: (type_expression
    (arrow)))

((type_annotation
  name: (lower_case_identifier) @_name
  typeExpression: (type_expression
    (arrow)))
  .
  (value_declaration
    functionDeclarationLeft: (function_declaration_left
      (lower_case_identifier) @function))
  (#eq? @function @_name))

(port_annotation
  name: (lower_case_identifier) @function
  typeExpression: (type_expression
    (arrow)))

(function_call_expr
  target: (value_expr
    (value_qid
      (lower_case_identifier) @function.call)))

; Operators
;----------
[
  (operator_identifier)
  (eq)
  "::"
] @operator

(backslash) @keyword.function

; Modules
;--------
(module_declaration
  (upper_case_qid
    (upper_case_identifier) @module))

(import_clause
  (upper_case_qid
    (upper_case_identifier) @module))

(as_clause
  (upper_case_identifier) @module)

(value_expr
  (value_qid
    (upper_case_identifier) @module))

; Types
;------
(type_declaration
  (upper_case_identifier) @type)

(type_ref
  (upper_case_qid
    (upper_case_identifier) @type))

(type_variable
  (lower_case_identifier) @type)

(lower_type_name
  (lower_case_identifier) @type)

(record_type
  (record_base_identifier
    (lower_case_identifier) @type))

(exposed_type
  (upper_case_identifier) @type)

(type_alias_declaration
  (upper_case_identifier) @type.definition)

(field_type
  name: (lower_case_identifier) @variable.member)

(field
  name: (lower_case_identifier) @variable.member)

(type_declaration
  (union_variant
    (upper_case_identifier) @constructor))

(nullary_constructor_argument_pattern
  (upper_case_qid
    (upper_case_identifier) @constructor))

(union_pattern
  (upper_case_qid
    (upper_case_identifier) @constructor))

(value_expr
  (upper_case_qid
    (upper_case_identifier)) @constructor)

; Module prefix (e.g. `Maybe` in `Maybe.Just`)
(upper_case_qid
  (upper_case_identifier) @module
  .
  (dot))

; Literals
;---------
(number_constant_expr
  (number_literal) @number)

(upper_case_qid
  ((upper_case_identifier) @boolean
    (#any-of? @boolean "True" "False")))

[
  (open_quote)
  (close_quote)
] @string

(string_constant_expr
  (string_escape) @string.escape)

(string_constant_expr
  (regular_string_part) @string)

[
  (open_char)
  (close_char)
] @character

(char_constant_expr
  (string_escape) @string.escape)

(char_constant_expr
  (regular_string_part) @character)
