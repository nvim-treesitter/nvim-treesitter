; Variables
(label) @variable

(identifier
  (de_bruijn_index) @operator)

; Imports
[
  (missing_import)
  (env_import)
  (import_as_bytes)
  (import_as_location)
  (import_as_text)
  "as"
  "using"
] @keyword.import

(local_import) @string.special.path

(http_import) @string.special.url

[
  (env_variable)
  (import_hash)
] @string.special

; Types
((let_binding
  (label) @type)
  (#lua-match? @type "^%u"))

(union_type_entry
  (label) @constant)

((primitive_expression
  .
  (identifier
    (label) @type) .)
  (#lua-match? @type "^%u"))

; Functions
(let_binding
  (label) @function
  .
  (assign_operator)
  .
  (expression
    .
    (lambda_expression)))

(let_binding
  (label) @function
  .
  (type_operator)
  .
  (expression
    .
    [
      (forall_expression)
      (function_type)
    ]))

; Parameters
(lambda_expression
  label: (label) @variable.parameter)

; Fields
[
  (record_literal_entry
    (label) @variable.member)
  (record_type_entry
    (label) @variable.member)
]

(selector
  (selector_dot)
  (_) @variable.member)

; Keywords
[
  "let"
  "in"
  (forall_operator)
] @keyword

(lambda_operator) @keyword.function

"assert" @keyword.debug

"with" @keyword.operator

; Operators
[
  (assign_operator)
  (infix_operator)
  (completion_operator)
  (empty_record_literal)
] @operator

; Builtins
(builtin_function) @function.builtin

(builtin
  [
    "Natural/build"
    "Natural/fold"
    "Natural/isZero"
    "Natural/even"
    "Natural/odd"
    "Natural/subtract"
    "Natural/toInteger"
    "Natural/show"
    "Integer/toDouble"
    "Integer/show"
    "Integer/negate"
    "Integer/clamp"
    "Double/show"
    "List/build"
    "List/fold"
    "List/length"
    "List/head"
    "List/last"
    "List/indexed"
    "List/reverse"
    "Text/show"
    "Text/replace"
    "Date/show"
    "Time/show"
    "TimeZone/show"
  ] @function.builtin)

(builtin
  [
    "Bool"
    "Natural"
    "Integer"
    "Double"
    "List"
    "Text"
    "Optional"
    "Date"
    "Time"
    "TimeZone"
    "Type"
    "Kind"
    "Sort"
  ] @type.builtin)

; Punctuation
[
  ","
  "|"
] @punctuation.delimiter

[
  (selector_dot)
  (type_operator)
  (assert_operator)
  (arrow_operator)
] @punctuation.delimiter

[
  "{"
  "}"
] @punctuation.bracket

[
  "["
  "]"
] @punctuation.bracket

[
  "("
  ")"
] @punctuation.bracket

[
  "<"
  ">"
] @punctuation.bracket

; Conditionals
[
  "if"
  "then"
  "else"
] @keyword.conditional

; Literals
[
  (text_literal)
  (bytes_literal)
] @string

(interpolation
  [
    "${"
    "}"
  ] @punctuation.special)

[
  (double_quote_escaped)
  (single_quote_escaped)
] @string.escape

[
  (integer_literal)
  (natural_literal)
] @number

(double_literal) @number.float

(boolean_literal) @boolean

(builtin
  "None") @constant.builtin

; Comments
[
  (line_comment)
  (block_comment)
] @comment @spell
