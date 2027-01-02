; Constants
(integer) @number

; Variables and Symbols
(typed_binding
  (atom
    (qid) @variable))

(untyped_binding) @variable

(typed_binding
  (expr) @type)

(id) @function

(bid) @function

(function_name
  (atom
    (qid) @function))

(field_name) @variable.member

(generalize
  (signature
    (field_name) @variable))

[
  (data_name)
  (record_name)
] @type

; Set
[
  (SetN)
  "Prop"
] @type.builtin

(expr
  .
  (atom) @function)

((atom) @boolean
  (#any-of? @boolean "true" "false" "True" "False"))

; Imports and Module Declarations
[
  "import"
  "open"
] @keyword.import

(module_name) @module

; Pragmas and comments
(pragma) @keyword.directive

(comment) @comment @spell

; Keywords
[
  "where"
  "rewrite"
  "postulate"
  "tactic"
  "quote"
  "renaming"
  "in"
  "hiding"
  "constructor"
  "let"
  "field"
  "mutual"
  "infix"
  "infixl"
  "infixr"
] @keyword

[
  "abstract"
  "private"
  "public"
] @keyword.modifier

[
  "data"
  "record"
  "module"
] @keyword.type

;(expr
;	f_name: (atom) @function)
; Brackets
[
  "("
  ")"
  "{"
  "}"
] @punctuation.bracket

"=" @operator
