; Primitives
(comment) @comment @spell

(nat) @number

(unit) @constant.builtin

(literal_char) @character

(literal_text) @string

(literal_boolean) @boolean

; Before all patterns for its children (e.g. "forall"), since the pattern for functions in
; (type_signature) delays these captures until "->", and they are then sorted by pattern
(term_type) @type

; Keywords
[
  "type"
  "namespace"
  "ability"
] @keyword.type

[
  "forall"
  "∀"
  "do"
  "let"
  "where"
  "handle"
] @keyword

[
  "structural"
  "unique"
] @keyword.modifier

(type_constructor) @type

((doc_block) @comment.documentation @spell
  (#set! priority 90))

[
  (operator)
  "|"
  (or)
  "="
] @operator

[
  "if"
  "else"
  "then"
  "match"
  "with"
  "cases"
] @keyword.conditional

(handler
  "with" @keyword)

(blank_pattern) @character.special

(pattern) @variable

"use" @keyword.import

; Types
(record_field
  (field_name) @variable.member
  type: (regular_identifier) @type)

(type_name) @type

(type_declaration
  (regular_identifier) @type)

(type_declaration
  [
    "="
    "|"
  ]
  .
  (regular_identifier) @constructor)

(ability_name
  (path)? @module
  (regular_identifier) @type)

(ability_declaration
  (ability_name) @type
  (type_argument) @type)

(constructor
  (constructor_name) @constructor)

(constructor
  type: (regular_identifier) @type)

(effect
  (regular_identifier) @attribute) ; NOTE: an effect is a special type

; Namespaces
(path) @module

(namespace) @module

; Terms
(type_signature
  term_name: (path) @module
  term_name: (regular_identifier) @variable)

(type_signature
  term_name: (regular_identifier) @variable)

(type_signature
  term_name: (regular_identifier) @function
  (term_type
    "->"))

(term_definition
  name: (path) @module)

(term_definition
  name: (regular_identifier) @variable)

(term_definition
  name: (regular_identifier) @function
  .
  param: (_))

(term_definition
  name: (regular_identifier) @function
  .
  "="
  .
  (block_term
    .
    (literal_function)))

(term_definition
  param: (regular_identifier) @variable.parameter)

; Punctuation
[
  ":"
  "->"
] @punctuation.delimiter

[
  "("
  ")"
  "{"
  "}"
  "["
  "]"
] @punctuation.bracket

; The ">" is not in the tree, so the expression after it needs its own capture
(watch_expression) @keyword.directive

(watch_expression
  (_) @variable)

[
  "test>"
  "test.io>"
] @keyword.directive
