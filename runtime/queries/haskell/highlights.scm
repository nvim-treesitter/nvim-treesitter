; ----------------------------------------------------------------------------
; Parameters and variables
; NOTE: These are at the top, so that they have low priority,
; and don't override destructured parameters
(variable) @variable

(decl/function
  patterns: (patterns
    (_) @variable.parameter))

(expression/lambda
  patterns: (patterns
    (_) @variable.parameter)
  "->")

(decl/function
  (infix
    (pattern) @variable.parameter))

; ----------------------------------------------------------------------------
; Literals and comments
(integer) @number

(expression/literal
  (float)) @number.float

(char) @character

(string) @string

(comment) @comment

(haddock) @comment.documentation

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
  ","
  ";"
  "->"
  "=>"
  "::"
  "."
] @punctuation.delimiter

; ----------------------------------------------------------------------------
; Keywords, operators, includes
(pragma) @keyword.directive

[
  "if"
  "then"
  "else"
  "case"
  "of"
  "cases"
] @keyword.conditional

[
  "import"
  "qualified"
  "as"
  "hiding"
] @keyword.import

(foreign_export
  "export" @keyword.import)

[
  (operator)
  (constructor_operator)
  ".."
  "="
  "|"
  "<-"
  "`"
] @operator

"\\" @keyword.function

(negation
  "-" @operator)

; Marks on types, patterns, and type arguments
[
  "!"
  "~"
  "@"
] @punctuation.special

(as
  "@" @operator)

[
  (wildcard)
  (all_names)
] @character.special

(module
  (module_id) @module)

[
  "forall"
  ; "∀" ; utf-8 is not cross-platform safe
  "where"
  "let"
  "in"
  "instance"
  "pattern"
  "family"
  "deriving"
  "via"
  "do"
  "mdo"
  "rec"
  "infix"
  "infixl"
  "infixr"
  "foreign"
  "default"
  "role"
  "by"
  "using"
  "group"
] @keyword

[
  "class"
  "data"
  "newtype"
  "type"
  "module"
] @keyword.type

(export
  (namespace
    _ @keyword.import))

(import_name
  (namespace
    _ @keyword.import))

(module_export
  "module" @keyword.import)

(type_role) @keyword.modifier

(deriving_strategy
  _ @keyword.modifier)

(default_signature
  "default" @keyword.modifier)

; ----------------------------------------------------------------------------
; Functions and variables
(decl/function
  [
    name: (variable) @function
    names: (binding_list
      (variable) @function)
  ])

; Names in definitions without parameters are variables, unless they have a function type (see below)
(decl/signature
  [
    name: (variable) @variable
    names: (binding_list
      (variable) @variable)
  ])

(decl/bind
  [
    name: (variable) @variable
    names: (binding_list
      (variable) @variable)
  ])

; but consider a type that involves 'IO' a function
((decl/signature
  name: (variable) @function
  type: [
    (type/apply
      constructor: (name) @_type)
    (context
      type: (type/apply
        constructor: (name) @_type))
  ])
  (#eq? @_type "IO"))

((decl/signature
  name: (variable) @_name
  type: [
    (type/apply
      constructor: (name) @_type)
    (context
      type: (type/apply
        constructor: (name) @_type))
  ])
  .
  (decl/bind
    name: (variable) @function)
  (#eq? @_type "IO")
  (#eq? @function @_name))

((decl/signature
  name: (variable) @function)
  .
  (decl/function
    name: (variable) @function))

(decl/bind
  name: (variable) @function
  (match
    expression: (expression/lambda)))

(decl/bind
  name: (variable) @function
  (match
    expression: (expression/do)))

; view patterns
(view_pattern
  [
    (expression/variable) @function.call
    (expression/qualified
      (variable) @function.call)
  ])

; consider infix functions as operators
(infix_id
  [
    (variable) @operator
    (qualified
      (variable) @operator)
  ])

; decl/function calls with an infix operator
; e.g. func <$> a <*> b
; infix operators applied to variables
([
  (expression/variable) @variable
  (expression/qualified
    (variable) @variable)
]
  .
  (operator))

((operator)
  .
  [
    (expression/variable) @variable
    (expression/qualified
      (variable) @variable)
  ])

; infix operator function definitions
(function
  (infix
    left_operand: [
      (variable) @variable.parameter
      (qualified
        ((module) @module
          (variable) @variable))
    ])
  match: (match))

; decl/function calls with infix operators
([
  (expression/variable) @function.call
  (expression/qualified
    (variable) @function.call)
]
  .
  (operator) @_op
  (#any-of? @_op "$" "<$>" ">>=" "=<<"))

; right hand side of infix operator
((infix
  [
    (operator)
    (infix_id
      (variable))
  ] ; infix or `func`
  .
  [
    (variable) @function.call
    (qualified
      (variable) @function.call)
  ])
  .
  (operator) @_op
  (#any-of? @_op "$" "<$>" "=<<"))

; decl/function composition, arrows, monadic composition (lhs)
([
  (expression/variable) @function
  (expression/qualified
    (variable) @function)
]
  .
  (operator) @_op
  (#any-of? @_op "." ">>>" "***" ">=>" "<=<"))

; right hand side of infix operator
((infix
  [
    (operator)
    (infix_id
      (variable))
  ] ; infix or `func`
  .
  [
    (variable) @function
    (qualified
      (variable) @function)
  ])
  .
  (operator) @_op
  (#any-of? @_op "." ">>>" "***" ">=>" "<=<"))

; function composition, arrows, monadic composition (rhs)
((operator) @_op
  .
  [
    (expression/variable) @function
    (expression/qualified
      (variable) @function)
  ]
  (#any-of? @_op "." ">>>" "***" ">=>" "<=<"))

; function defined in terms of a function composition
(decl/function
  name: (variable) @function
  (match
    expression: (infix
      operator: (operator) @_op
      (#any-of? @_op "." ">>>" "***" ">=>" "<=<"))))

(apply
  [
    (expression/variable) @function.call
    (expression/qualified
      (variable) @function.call)
  ])

; function compositions, in parentheses, applied
; lhs
(apply
  .
  (expression/parens
    (infix
      [
        (variable) @function.call
        (qualified
          (variable) @function.call)
      ]
      .
      (operator))))

; rhs
(apply
  .
  (expression/parens
    (infix
      (operator)
      .
      [
        (variable) @function.call
        (qualified
          (variable) @function.call)
      ])))

; variables being passed to a function call
(apply
  (_)
  .
  [
    (expression/variable) @variable
    (expression/qualified
      (variable) @variable)
  ])

; main is always a function
; (this prevents `main = undefined` from being highlighted as a variable)
(decl/bind
  name: (variable) @function
  (#eq? @function "main"))

; scoped function types (func :: a -> b)
(signature
  pattern: (pattern/variable) @function
  type: (function))

; signatures that have a function type (also after a context or `forall`)
; + binds that follow them
(decl/signature
  [
    name: (variable) @function
    names: (binding_list
      (variable) @function)
  ]
  type: [
    (function)
    (linear_function)
    (context
      type: (function))
    (forall
      type: [
        (function)
        (context
          type: (function))
      ])
  ])

((decl/signature
  name: (variable) @_name
  type: [
    (function)
    (linear_function)
    (context
      type: (function))
    (forall
      type: [
        (function)
        (context
          type: (function))
      ])
  ])
  .
  (decl/bind
    name: (variable) @function)
  (#eq? @function @_name))

; Treat constructor assignments (smart constructors) as functions, e.g. mkJust = Just
(bind
  name: (variable) @function
  match: (match
    expression: (constructor)))

; Function composition
(bind
  name: (variable) @function
  match: (match
    expression: (infix
      operator: (operator) @_op
      (#eq? @_op "."))))

; ----------------------------------------------------------------------------
; Types
[
  (name)
  (type/variable)
  (type_param/variable)
] @type

(annotated
  (variable) @type)

(inferred
  (variable) @type)

(fundep
  (variable) @type)

(type/unit) @type

(type/unit
  [
    "("
    ")"
  ] @type)

(type/list
  [
    "["
    "]"
  ] @type)

(type/star) @type

(constructor) @constructor

; True or False
((constructor) @boolean
  (#any-of? @boolean "True" "False"))

; otherwise (= True)
((variable) @boolean
  (#eq? @boolean "otherwise"))

; ----------------------------------------------------------------------------
; Quasi-quotes
(quoter) @function.call

(quasiquote
  quoter: [
    (quoter) @_name
    (quoter
      (qualified
        id: (variable) @_name))
  ]
  (#eq? @_name "qq")
  body: (quasiquote_body) @string)

; namespaced quasi-quoter
(quoter
  [
    (variable) @function.call
    (_
      (module) @module
      .
      (variable) @function.call)
  ])

; Highlighting of quasiquote_body for other languages is handled by injections.scm
; ----------------------------------------------------------------------------
; Library functions that act like keywords
((variable) @function.builtin
  (#any-of? @function.builtin
    ; exceptions
    "error" "undefined" "try" "tryJust" "tryAny" "catch" "catches" "catchJust" "handle" "handleJust"
    "throw" "throwIO" "throwTo" "throwError" "ioError" "mask" "mask_" "uninterruptibleMask"
    "uninterruptibleMask_" "bracket" "bracket_" "bracketOnErrorSource" "finally" "fail"
    "onException" "expectationFailure"
    ; debugging
    "trace" "traceId" "traceShow" "traceShowId" "traceWith" "traceShowWith" "traceStack" "traceIO"
    "traceM" "traceShowM" "traceEvent" "traceEventWith" "traceEventIO" "flushEventLog" "traceMarker"
    "traceMarkerIO"))

; ----------------------------------------------------------------------------
; Fields
(field_name
  (variable) @variable.member)

(import_name
  (name)
  .
  (children
    (variable) @variable.member))

; ----------------------------------------------------------------------------
; Spell checking
(comment) @spell
