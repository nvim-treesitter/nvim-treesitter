; Identifiers
(identifier) @variable

((identifier) @variable.builtin
  (#eq? @variable.builtin "this"))

[
  (hole)
  (synthetic_hole)
  "_"
] @character.special

(synthetic_hole
  name: (identifier) @variable.builtin)

; `(· + 1)`
(cdot) @variable.parameter.builtin

(antiquotation) @variable.parameter

(antiquotation
  name: (identifier) @variable.parameter)

(antiquotation
  kind: (identifier) @type)

(token_antiquotation) @variable.parameter

; Literals
(number) @number

(float) @number.float

(char) @character

[
  (string)
  (raw_string)
  (interpolated_string)
] @string

(escape_sequence) @string.escape

(name_literal
  (identifier) @string.special.symbol) @string.special.symbol

((identifier) @boolean
  (#any-of? @boolean "true" "false"))

(symbol) @constant.builtin

; Functions
(application
  function: (identifier) @function.call)

(tactic
  name: (identifier) @function.call)

(tactic
  name: (identifier) @keyword.conditional
  (#any-of? @keyword.conditional
    "cases" "cases'" "rcases" "induction" "induction'" "by_cases" "split"))

(percent_macro
  name: (identifier) @function.macro
  "%" @function.macro)

(alternative
  pattern: (application
    function: (identifier) @constructor))

; Types
(sort) @type.builtin

((identifier) @type.builtin
  (#any-of? @type.builtin "True" "False"))

(sort
  level: (identifier) @type)

(universe
  name: (identifier) @type)

[
  (def
    universe: (identifier) @type)
  (theorem
    universe: (identifier) @type)
  (axiom
    universe: (identifier) @type)
  (opaque
    universe: (identifier) @type)
  (instance
    universe: (identifier) @type)
  (structure
    universe: (identifier) @type)
  (inductive
    universe: (identifier) @type)
  (constructor
    universe: (identifier) @type)
  (class_abbreviation
    universe: (identifier) @type)
  (local_definition
    universe: (identifier) @type)
  (universe_instantiation
    universe: (identifier) @type)
]

[
  (def
    type: (identifier) @type)
  (axiom
    type: (identifier) @type)
  (opaque
    type: (identifier) @type)
  (instance
    type: (identifier) @type)
  (structure
    type: (identifier) @type)
  (inductive
    type: (identifier) @type)
  (constructor
    type: (identifier) @type)
  (field
    type: (identifier) @type)
  (local_definition
    type: (identifier) @type)
  (field_assignment
    type: (identifier) @type)
  (let
    type: (identifier) @type)
  (initialize
    type: (identifier) @type)
  (type_ascription
    type: (identifier) @type)
  (explicit_binder
    type: (identifier) @type)
  (implicit_binder
    type: (identifier) @type)
  (strict_implicit_binder
    type: (identifier) @type)
  (instance_binder
    type: (identifier) @type)
]

; Applied types
[
  (def
    type: (application
      function: (identifier) @type))
  (axiom
    type: (application
      function: (identifier) @type))
  (opaque
    type: (application
      function: (identifier) @type))
  (instance
    type: (application
      function: (identifier) @type))
  (structure
    type: (application
      function: (identifier) @type))
  (inductive
    type: (application
      function: (identifier) @type))
  (constructor
    type: (application
      function: (identifier) @type))
  (field
    type: (application
      function: (identifier) @type))
  (local_definition
    type: (application
      function: (identifier) @type))
  (field_assignment
    type: (application
      function: (identifier) @type))
  (let
    type: (application
      function: (identifier) @type))
  (initialize
    type: (application
      function: (identifier) @type))
  (type_ascription
    type: (application
      function: (identifier) @type))
  (explicit_binder
    type: (application
      function: (identifier) @type))
  (implicit_binder
    type: (application
      function: (identifier) @type))
  (strict_implicit_binder
    type: (application
      function: (identifier) @type))
  (instance_binder
    type: (application
      function: (identifier) @type))
]

[
  (structure
    extends: (identifier) @type)
  (structure
    extends: (application
      function: (identifier) @type))
  (class_abbreviation
    class: (identifier) @type)
  (class_abbreviation
    class: (application
      function: (identifier) @type))
  (def
    deriving: (identifier) @type)
  (structure
    deriving: (identifier) @type)
  (inductive
    deriving: (identifier) @type)
  (deriving_command
    class: (identifier) @type)
  (deriving_command
    target: (identifier) @type)
]

; Syntax categories
[
  (syntax_definition
    category: (identifier) @type)
  (macro
    category: (identifier) @type)
  (elab
    category: (identifier) @type)
  (elab_rules
    category: (identifier) @type)
  (quotation
    category: (identifier) @type)
  (syntax_category
    name: (identifier) @type)
  (syntax_binding
    syntax: (identifier) @type)
  (syntax_definition
    item: (identifier) @type)
]

; Declarations
[
  (def
    name: (identifier) @function)
  (theorem
    name: (identifier) @function)
  (opaque
    name: (identifier) @function)
  (axiom
    name: (identifier) @function)
  (instance
    name: (identifier) @function)
  (alias
    name: (identifier) @function)
  (local_definition
    name: (identifier) @function)
  (simproc
    name: (identifier) @function)
]

; Names without parameters are variables, unless they have a function type
([
  (def
    name: (identifier) @variable
    .
    ":"
    .
    type: _ @_type)
  (opaque
    name: (identifier) @variable
    .
    ":"
    .
    type: _ @_type)
  (axiom
    name: (identifier) @variable
    .
    ":"
    .
    type: _ @_type)
  (instance
    name: (identifier) @variable
    .
    ":"
    .
    type: _ @_type)
  (local_definition
    name: (identifier) @variable
    .
    ":"
    .
    type: _ @_type)
]
  (#not-lua-match? @_type "→")
  (#not-lua-match? @_type "%->")
  (#not-lua-match? @_type "^∀")
  (#not-lua-match? @_type "^forall"))

; ... or the value is a function
([
  (def
    name: (identifier) @variable
    .
    ":="
    .
    body: _ @_body)
  (local_definition
    name: (identifier) @variable
    .
    ":="
    .
    body: _ @_body)
]
  (#not-kind-eq? @_body "fun"))

(initialize
  name: (identifier) @variable)

[
  (structure
    name: (identifier) @type.definition)
  (class_abbreviation
    name: (identifier) @type.definition)
  (inductive
    name: (identifier) @type.definition)
]

[
  (constructor
    name: (identifier) @constructor)
  (dot_identifier
    name: (identifier) @constructor)
]

; Fields
[
  (field
    name: (identifier) @variable.member)
  (field_assignment
    name: (identifier) @variable.member)
  (projection
    field: (identifier) @variable.member)
]

(application
  function: (projection
    field: (identifier) @function.method.call))

(pipe_projection
  field: (identifier) @function.method.call)

; Parameters
(binders
  (identifier) @variable.parameter)

(binders
  [
    (anonymous_constructor
      (identifier) @variable.parameter)
    (tuple
      (identifier) @variable.parameter)
    (parenthesized
      (identifier) @variable.parameter)
  ])

[
  (explicit_binder
    name: (identifier) @variable.parameter)
  (implicit_binder
    name: (identifier) @variable.parameter)
  (strict_implicit_binder
    name: (identifier) @variable.parameter)
  (instance_binder
    name: (identifier) @variable.parameter)
  (named_argument
    name: (identifier) @variable.parameter)
  (syntax_binding
    name: (identifier) @variable.parameter)
]

; Modules and namespaces
[
  (import
    name: (identifier) @module)
  (namespace
    name: (identifier) @module)
  (section
    name: (identifier) @module)
  (end
    name: (identifier) @module)
  (open
    namespace: (identifier) @module)
  (open
    scoped: (identifier) @module)
  (export
    namespace: (identifier) @module)
  (modifiers
    namespace: (identifier) @module)
]

; Attributes and options
(attribute
  name: (identifier) @attribute)

[
  (set_option
    name: (identifier) @property)
  (config
    name: (identifier) @property)
  (keyword_application
    class: (identifier) @property)
  (flag) @property
]

; Keywords
[
  "attribute"
  "at"
  "by"
  "by?"
  "calc"
  "coinductive_fixpoint"
  "decreasing_by"
  "deriving"
  "do"
  "do<-"
  "do←"
  "end"
  "extends"
  "from"
  "generalizing"
  "have"
  "have'"
  "haveI"
  "in"
  "include"
  "inductive_fixpoint"
  "initialize"
  "builtin_initialize"
  "let"
  "let'"
  "letI"
  "let_delayed"
  "let_expr"
  "let_fun"
  "monotonicity"
  "obtain"
  "omit"
  "partial_fixpoint"
  "replace"
  "section"
  "set"
  "set!"
  "show"
  "structural"
  "suffices"
  "termination_by"
  "termination_by?"
  "tfae_have"
  "universe"
  "universes"
  "using"
  "using!"
  "variable"
  "where"
  "with"
  (mutual)
  "alias"
  "axiom"
  "instance"
] @keyword

[
  "infix"
  "infixl"
  "infixr"
  "prefix"
  "postfix"
  "notation"
  "notation3"
  "syntax"
  "declare_syntax_cat"
  "unif_hint"
  "grind_pattern"
  "simproc"
  "simproc_decl"
  "dsimproc"
  "dsimproc_decl"
  "cbv_simproc"
  "cbv_simproc_decl"
  "builtin_simproc"
  "builtin_simproc_decl"
  "builtin_dsimproc"
  "builtin_dsimproc_decl"
  "builtin_cbv_simproc"
  "builtin_cbv_simproc_decl"
] @keyword

; Commands and terms that begin with a word, but have no syntax of their own
[
  (custom_command
    name: (identifier) @keyword)
  (keyword_application
    name: (identifier) @keyword)
  (specification
    name: (identifier) @keyword)
  (simproc
    phase: (identifier) @keyword.modifier)
]

((keyword_application
  name: (identifier) @function.macro)
  (#any-of? @function.macro
    "throwError" "throwErrorAt" "panic!" "assert!" "debug_assert!" "dbg_trace" "trace["))

((keyword_application
  name: (identifier) @keyword.modifier)
  (#any-of? @keyword.modifier "unsafe" "private"))

[
  "def"
  "theorem"
  "lemma"
  "example"
  "abbrev"
  "opaque"
  "fun"
  "λ"
  "⇓"
  "⇓?"
  "macro"
  "macro_rules"
  "elab"
  "elab_rules"
] @keyword.function

[
  "configuration"
  "structure"
  "inductive"
  "coinductive"
  "class"
  "module"
  "namespace"
] @keyword.type

(deriving_command
  "for" @keyword)

(custom_command
  "for" @keyword)

[
  "import"
  "open"
  "export"
  "hiding"
  "renaming"
  "prelude"
  "all"
] @keyword.import

[
  "noncomputable"
  "partial"
  "nonrec"
  "private"
  "protected"
  "public"
  "meta"
  "unsafe"
  "mut"
  "rec"
  "scoped"
  "local"
] @keyword.modifier

[
  "if"
  "bif"
  "then"
  "else"
  "match"
  "match_expr"
  "unless"
] @keyword.conditional

(match
  "with" @keyword.conditional)

[
  "while"
  "repeat"
  "until"
  (break)
  (continue)
] @keyword.repeat

(for
  [
    "for"
    "do"
  ] @keyword.repeat)

(while
  "do" @keyword.repeat)

(for_range
  "in" @keyword.repeat)

"return" @keyword.return

[
  "try"
  "catch"
  "finally"
  (sorry)
] @keyword.exception

[
  "forall"
  "exists"
  "matches"
] @keyword.operator

; `#check`, `#eval`, …
(hash_command
  name: (identifier) @keyword.debug)

"set_option" @keyword.directive

; Operators
; (Those that are also used in other syntax are anonymous nodes.)
[
  (operator)
  (star)
  ":="
  "←"
  "<-"
  "="
  "<="
  "↔"
  "||"
  "&&"
  "¬"
  "!"
  "?"
  "+"
  "-"
  "*"
  "%"
  "∂"
  "#"
  "$"
  "<;>"
  "<|>"
  "|>."
  "×"
  "×'"
  "∀"
  "∃"
  "Σ"
  "Σ'"
  "Π"
  "↑"
  "↓"
  "↾"
  "*...*"
  "*..."
] @operator

(binary_operation
  operator: "::" @operator)

; Punctuation
[
  ","
  ";"
  "."
  ":"
  "|"
  "//"
  "→"
  "->"
  "=>"
  "↦"
] @punctuation.delimiter

(constructor
  "::" @punctuation.delimiter)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
  "{{"
  "}}"
  "⦃"
  "⦄"
  "⟨"
  "⟩"
  "@["
  "#["
  ".{"
  ".("
  "-["
  "+1]"
  "‹"
  "›"
  "⟦"
  "⟧"
  "⟪"
  "⟫"
  "⁅"
  "⁆"
  "⌊"
  "⌋"
  "⌈"
  "⌉"
  "⌜"
  "⌝"
  "‖"
] @punctuation.bracket

; `xs[i]'h`
(index
  "'" @punctuation.bracket)

[
  (ellipsis)
  "@"
  "&"
] @punctuation.special

(named_pattern
  "@" @operator)

; `?foo`
(synthetic_hole
  "?" @punctuation.special)

(tactic_block
  [
    "·"
    "."
  ] @punctuation.special)

(interpolation
  [
    "{"
    "}"
  ] @punctuation.special)

(quotation
  [
    "`"
    "``"
  ] @punctuation.special)

; Comments
[
  (line_comment)
  (block_comment)
] @comment @spell

[
  (doc_comment)
  (module_doc_comment)
] @comment.documentation @spell
