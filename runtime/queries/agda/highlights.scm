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

(bid) @variable.parameter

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

; Names in expressions
(expr
  (atom
    (qid) @variable))

(expr
  .
  (atom
    (qid) @function.call)
  .
  (atom
    [
      "("
      "{"
      (literal)
    ]))

; Exclude infix operators, which are also parsed as arguments
(expr
  .
  (atom
    (qid) @function.call)
  .
  (atom
    (qid) @_arg)
  (#lua-match? @_arg "^[%w_]"))

; Names in types
(typed_binding
  (expr
    (atom
      (qid) @type)))

(signature
  (expr
    (atom
      (qid) @type)))

(rhs
  ":"
  (expr
    (atom
      (qid) @type)))

(data
  ":"
  (expr
    (atom
      (qid) @type)))

(expr
  .
  (atom
    (qid) @type)
  .
  [
    "→"
    "->"
  ])

(expr
  [
    "→"
    "->"
  ]
  (expr
    (atom
      (qid) @type)))

(forall
  (expr
    (atom
      (qid) @type)))

; Literals
(literal) @string

((qid) @number
  (#lua-match? @number "^%d+$"))

((qid) @boolean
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
  "using"
  "to"
  "with"
  "do"
  "instance"
  "variable"
  "macro"
  "syntax"
  "pattern"
  "primitive"
  "overlap"
  "inductive"
  "coinductive"
  "eta-equality"
  "no-eta-equality"
  "unquote"
  "unquoteDecl"
  "unquoteDef"
  "quoteTerm"
  "quoteGoal"
  "quoteContext"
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
  "codata"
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
