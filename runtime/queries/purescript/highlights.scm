; ----------------------------------------------------------------------------
; Literals and comments
(integer) @number

(exp_literal
  (number)) @number.float

(char) @character

[
  (string)
  (triple_quote_string)
] @string

(comment) @comment @spell

; ----------------------------------------------------------------------------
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
  (comma)
  ";"
  (qualified_module) ; grabs the `.` (dot), ex: import System.IO
  "."
  "->"
  "→"
  "=>"
  "⇒"
  "<="
  "⇐"
  "::"
  "∷"
] @punctuation.delimiter

; ----------------------------------------------------------------------------
; Keywords, operators, includes
[
  "if"
  "then"
  "else"
  "case"
  "of"
] @keyword.conditional

[
  "import"
  "hiding"
] @keyword.import

[
  (operator)
  (type_operator)
  "="
  "|"
  "<-"
  "←"
  "`"
  "@"
] @operator

"\\" @keyword.function

(exp_negation
  "-" @operator)

(pat_negation
  "-" @operator)

(exp_type_application
  "@" @punctuation.special)

(forall
  "@" @punctuation.special)

; Arrows in types are parsed as operators
((type_operator) @punctuation.delimiter
  (#any-of? @punctuation.delimiter "->" "→" "=>" "⇒"))

(qualified_module
  (module) @constructor)

(module) @module

(qualified_type
  (module) @module)

(qualified_variable
  (module) @module)

(import
  (module) @module)

[
  (where)
  "let"
  "in"
  "instance"
  "derive"
  "foreign"
  "as"
  "do"
  "ado"
  "forall"
  "∀"
  "infix"
  "infixl"
  "infixr"
] @keyword

[
  "data"
  "type"
  "newtype"
  "class"
  "module"
] @keyword.type

(class_instance
  "else" @keyword)

(type_role_declaration
  "role" @keyword
  role: (type_role) @keyword.modifier)

(derive_declaration
  "newtype" @keyword.modifier)

(import
  "as" @keyword.import)

(export
  [
    "class"
    "module"
    "type"
  ] @keyword.import)

(class_import
  "class" @keyword.import)

(type_operator_import
  "type" @keyword.import)

; `_` wildcards in if-then-else and case-of expressions,
; as well as record updates and operator sections
[
  "_"
  (hole)
  (all_names)
] @character.special

; ----------------------------------------------------------------------------
; Functions and variables
(variable) @variable

(exp_apply
  .
  (exp_name
    (variable) @function.call))

(exp_apply
  .
  (exp_name
    (qualified_variable
      (variable) @function.call)))

[
  (field_name)
  (field_pun)
] @variable.member

(record_accessor
  (variable) @variable.member)

(exp_record_access
  field: (variable) @variable.member)

; Names in definitions without parameters are variables, unless they have a function type
; (possibly after a constraint)
((signature
  name: (variable) @function
  (type_infix
    [
      (type_operator) @_arrow
      (type_infix
        (type_operator) @_arrow)
    ]))
  (#any-of? @_arrow "->" "→" "~>"))

((signature
  name: (variable) @_name
  (type_infix
    [
      (type_operator) @_arrow
      (type_infix
        (type_operator) @_arrow)
    ]))
  .
  (function
    name: (variable) @function)
  (#any-of? @_arrow "->" "→" "~>")
  (#eq? @function @_name))

((foreign_import
  (variable) @function
  (type_infix
    [
      (type_operator) @_arrow
      (type_infix
        (type_operator) @_arrow)
    ]))
  (#any-of? @_arrow "->" "→" "~>"))

(kind_declaration
  (class_name) @type)

(function
  name: (variable) @function
  .
  (patterns))

(function
  name: (variable) @function
  .
  "="
  .
  (exp_lambda))

(instance_name) @variable

; true or false
((variable) @boolean
  (#any-of? @boolean "true" "false"))

; The former one works for `tree-sitter highlight` but not in Helix/Kakoune.
; The latter two work in Helix (but not Kakoune) and are a good compromise between not highlighting anything at all
; as an operator and leaving it to the child nodes, and highlighting everything as an operator.
(exp_ticked
  (_) @operator)

(exp_ticked
  (exp_name
    (variable) @operator))

(exp_ticked
  (exp_name
    (qualified_variable
      (variable) @operator)))

; ----------------------------------------------------------------------------
; Types
(type) @type

(constructor) @constructor
