; ------------------------------------------------------------------------------
; Literals and comments
[
  (integer)
  (quantity)
] @number

(literal
  (number)) @number.float

(char) @character

[
  (string)
  (pat_string)
  (triple_quote_string)
] @string

(comment) @comment @spell

((comment) @comment.documentation
  (#lua-match? @comment.documentation "^|||"))

(unit) @constant.builtin

; more general captures are moved to the top
; before overwritten later by more specific captures
[
  (loname)
  (caname)
] @variable

; ------------------------------------------------------------------------------
; Punctuation
[
  "("
  ")"
  "{"
  "@{"
  "}"
  "["
  "[<"
  "]"
] @punctuation.bracket

[
  (comma)
  (colon)
  (tuple_operator)
  "."
  "->"
  "→"
  "=>"
  "⇒"
] @punctuation.delimiter

; Only names in the patterns of a function or lambda are parameters
((pat_name
  (loname) @variable.parameter)
  (#has-ancestor? @variable.parameter patterns lambda_args))

; ------------------------------------------------------------------------------
; Types
(signature
  (loname) @type)

; ------------------------------------------------------------------------------
; Keywords, operators, imports
[
  "if"
  "then"
  "else"
  "case"
  "of"
  "\\case"
] @keyword.conditional

[
  "import"
  "as"
] @keyword.import

(wildcard) @character.special

[
  (operator)
  (pat_op)
  (equal)
  "|"
  "<="
  "⇐"
  "<-"
  "←"
  "`"
] @operator

"\\" @keyword.function

(qualified_loname
  (caname) @module)

(qualified_caname
  (caname) @constructor)

(qualified_operator
  (caname) @module)

(import
  [
    (caname) @module
    (qualified_caname
      (caname) @module)
  ])

(module
  [
    (caname) @module
    (qualified_caname
      (caname) @module)
  ])

(namespace
  name: [
    (caname) @module
    (qualified_caname
      (caname) @module)
  ])

[
  "let"
  "in"
  (where)
  "rewrite"
  "implementation"
  "using"
  "parameters"
  "do"
  (forall)
  (fixity)
  (impossible)
  "with"
  "proof"
  "mutual"
] @keyword

[
  (visibility)
  (totality)
] @keyword.modifier

(import
  "public" @keyword.modifier)

(auto) @keyword.modifier

(default
  "default" @keyword.modifier)

[
  "data"
  "interface"
  "record"
  "module"
  "namespace"
] @keyword.type

[
  "="
  "$="
  ":="
] @operator

(hole) @label

[
  (pragma_language)
  (pragma_default)
  (pragma_builtin)
  (pragma_name)
  (pragma_ambiguity_depth)
  (pragma_auto_implicit_depth)
  (pragma_logging)
  (pragma_prefix_record_projections)
  (pragma_transform)
  (pragma_unbound_implicits)
  (pragma_auto_lazy)
  (pragma_search_timeout)
  (pragma_nf_metavar_threshold)
  (pragma_cg)
  (pragma_allow_overloads)
  (pragma_deprecate)
  (pragma_inline)
  (pragma_noinline)
  (pragma_tcinline)
  (pragma_hide)
  (pragma_unhide)
  (pragma_unsafe)
  (pragma_spec)
  (pragma_foreign)
  (pragma_foreign_impl)
  (pragma_export)
  (pragma_nomangle)
  (pragma_hint)
  (pragma_defaulthint)
  (pragma_globalhint)
  (pragma_extern)
  (pragma_macro)
  (pragma_start)
  (pragma_rewrite)
  (pragma_pair)
  (pragma_integerLit)
  (pragma_stringLit)
  (pragma_charLit)
  (pragma_doubleLit)
  (pragma_TTImpLit)
  (pragma_declsLit)
  (pragma_nameLit)
  (pragma_runElab)
  (pragma_search)
  (pragma_World)
  (pragma_MkWorld)
  (pragma_syntactic)
] @keyword.directive

; ------------------------------------------------------------------------------
; Functions and variables
; Applications are flat (`f x y`): a name is called if it is followed by an argument, ...
; (alternatives instead of `#kind-eq?` would make this query take half a second to load)
((exp_name
  (loname) @function.call)
  .
  _ @_next
  (#kind-eq? @_next
    "exp_name" "literal" "string" "triple_quote_string" "unit" "wildcard" "hole" "exp_list"
    "exp_list_comprehension" "exp_tuple" "exp_braces" "exp_explicit_impl" "exp_quasiquotation"
    "type_braces" "record_update" "exp_do" "exp_lambda" "exp_case"))

((exp_name
  (loname) @function.call)
  .
  _ @_next
  (#any-of? @_next "(" "$" "!" "?"))

(exp_ticked
  (exp_name
    (loname) @function.call))

; ... unless it is an argument itself
([
  ")"
  (exp_name)
  (literal)
  (string)
  (triple_quote_string)
  (unit)
  (wildcard)
  (hole)
  (exp_list)
  (exp_list_comprehension)
  (exp_tuple)
  (exp_braces)
  (exp_explicit_impl)
  (exp_quasiquotation)
  (type_braces)
  (record_update)
]
  .
  (exp_name
    (loname) @variable))

; The anchors above skip the tokens in comprehensions (`[x | x <- f xs]`)
(exp_list_comprehension
  (exp_name
    (loname) @variable)
  .
  "|")

(exp_list_comprehension
  "<-"
  .
  (exp_name
    (loname) @function.call)
  .
  [
    "("
    (exp_name)
    (literal)
    (string)
    (exp_list)
    (exp_tuple)
  ])

(constructor
  "constructor" @keyword.function
  .
  (caname) @constructor)

(data
  [
    "="
    "|"
  ]
  .
  (exp_name
    (caname) @constructor))

(data_body
  (signature
    name: (caname) @constructor))

(pat_name
  (caname) @constructor)

; Module prefix in patterns (e.g. `L.Bar`)
((pat_name
  (caname) @module)
  .
  (pat_op) @punctuation.delimiter
  (#eq? @punctuation.delimiter "."))

((caname) @boolean
  (#any-of? @boolean "True" "False"))

(record_field
  (loname) @variable.member)

(exp_record_access
  field: (_) @variable.member)

(record_update
  (field_name) @variable.member)

; Names in definitions without parameters are variables, unless they have a function type
(signature
  name: (loname) @variable)

(signature
  name: (loname) @function
  (arrow_separator
    [
      "->"
      "→"
    ]))

(function
  (lhs
    (funvar
      subject: [
        (loname)
        (caname)
      ] @function
      .
      (patterns))))

(function
  (lhs
    (funvar
      subject: (loname) @function))
  .
  (rhs
    .
    "="
    .
    (exp_lambda)))

((signature
  name: (loname) @_name
  (arrow_separator
    [
      "->"
      "→"
    ]))
  .
  (function
    (lhs
      (funvar
        subject: (loname) @function)))
  (#eq? @function @_name))

(data
  name: (data_name) @type)

(record_name
  (caname) @type)

(interface_head
  name: (interface_name) @type)

(implementation_head
  (interface_name) @type)
