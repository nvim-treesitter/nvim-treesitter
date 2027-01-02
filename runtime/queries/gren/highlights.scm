; Keywords
[
  (as)
  (port)
  (alias)
  (infix)
  "let"
  "in"
] @keyword

; Keywords - Conditionals
[
  "if"
  "then"
  "else"
  (when)
  (is)
] @keyword.conditional

; Keywords - Imports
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

; Operators
[
  (operator_identifier)
  (eq)
] @operator

(backslash) @keyword.function

; Punctuation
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
  "|"
  (dot)
  (arrow)
  (colon)
] @punctuation.delimiter

; Comments
[
  (block_comment)
  (line_comment)
] @comment @spell

((block_comment) @comment.documentation
  (#lua-match? @comment.documentation "^{%-|"))

; Strings
[
  (close_quote)
  (open_quote)
  (regular_string_part)
] @string

; Strings - Escape
(string_escape) @string.escape

; Characters
[
  (open_char)
  (close_char)
] @character

(char_constant_expr
  (regular_string_part) @character)

; Names in definitions without parameters are variables, unless they have a function type
(type_annotation
  (lower_case_identifier) @variable)

(function_declaration_left
  (lower_case_identifier) @variable)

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
  (lower_case_identifier) @function)

(function_declaration_left
  .
  (lower_case_identifier) @function
  .
  _)

(value_declaration
  functionDeclarationLeft: (function_declaration_left
    (lower_case_identifier) @function)
  .
  (eq)
  .
  (anonymous_function_expr))

(function_call_expr
  target: (value_expr
    (value_qid
      (lower_case_identifier) @function.call)))

(function_call_expr
  target: (value_expr
    (value_qid
      (upper_case_identifier) @module)))

(field_access_expr
  target: (value_expr
    (value_qid
      (lower_case_identifier) @variable)))

(field_access_expr
  (dot)
  .
  (lower_case_identifier) @variable.member)

(lower_pattern) @variable

(function_declaration_left
  (lower_pattern) @variable.parameter)

[
  (function_declaration_left
    (pattern
      [
        (lower_pattern) @variable.parameter
        (union_pattern
          (lower_pattern) @variable.parameter)
      ]))
  (anonymous_function_expr
    param: (pattern
      [
        (lower_pattern) @variable.parameter
        (union_pattern
          (lower_pattern) @variable.parameter)
      ]))
]

(record_pattern_field
  [
    (lower_pattern)
    (lower_case_identifier)
  ] @variable.member)

(field
  name: (lower_case_identifier) @variable.member)

(field_type
  name: (lower_case_identifier) @variable.member)

(record_base_identifier) @variable

(number_constant_expr) @number

[
  (module)
  (type)
] @keyword.type

(type_declaration
  (upper_case_identifier) @type)

(type_ref) @type

(type_alias_declaration
  name: (upper_case_identifier) @type)

(union_variant
  (upper_case_identifier) @constructor)

(union_pattern
  constructor: (upper_case_qid
    (upper_case_identifier) @constructor))

(value_expr
  (upper_case_qid
    (upper_case_identifier)) @constructor)

; Module prefix (e.g. `Maybe` in `Maybe.Just`)
[
  (type_ref
    (upper_case_qid
      (upper_case_identifier) @module
      .
      (dot)))
  (union_pattern
    (upper_case_qid
      (upper_case_identifier) @module
      .
      (dot)))
  (value_expr
    (upper_case_qid
      (upper_case_identifier) @module
      .
      (dot)))
]

(upper_case_qid
  ((upper_case_identifier) @boolean
    (#any-of? @boolean "True" "False")))
