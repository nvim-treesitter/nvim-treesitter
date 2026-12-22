; The lines of a declaration are indented by one level, and those of its signature by two
[
  (def)
  (theorem)
  (instance)
  (example)
  (axiom)
  (opaque)
  (structure)
  (inductive)
  (local_definition)
] @indent.always

([
  (def
    type: (_) @indent)
  (theorem
    type: (_) @indent)
  (instance
    type: (_) @indent)
  (example
    type: (_) @indent)
  (axiom
    type: (_) @indent)
  (opaque
    type: (_) @indent)
  (structure
    type: (_) @indent)
  (inductive
    type: (_) @indent)
  (local_definition
    type: (_) @indent)
]
  (#set! scope "header"))

; a type that starts with the `:` on its own line
([
  (def
    ":" @indent)
  (theorem
    ":" @indent)
  (instance
    ":" @indent)
  (example
    ":" @indent)
  (axiom
    ":" @indent)
  (opaque
    ":" @indent)
  (structure
    ":" @indent)
  (inductive
    ":" @indent)
  (local_definition
    ":" @indent)
]
  (#set! scope "header"))

([
  (binders)
  (specification)
] @indent
  (#has-parent? @indent
    def theorem instance example axiom opaque structure inductive local_definition)
  (#set! scope "header"))

([
  (explicit_binder)
  (implicit_binder)
  (strict_implicit_binder)
  (instance_binder)
] @indent
  (#has-parent? @indent variable)
  (#set! scope "header"))

; (the `local_definition` of a `let rec` has a scope of its own)
((let
  !body) @indent
  (#not-lua-match? @indent "^let%s+rec%s"))

[
  (have
    !body)
  (show)
  (suffices
    !body)
  (obtain)
  (forall)
  (exists)
  (if)
  (for)
  (while)
  (unless)
  (repeat)
  (try)
  (catch)
  (finally)
  (return)
  (alternative)
  (assignment)
  (set_builder)
  (explicit_binder)
  (implicit_binder)
  (strict_implicit_binder)
  (instance_binder)
  (attributes)
  (field_assignment)
  (field)
  (constructor)
  (macro)
  (elab)
  (macro_rules)
  (elab_rules)
  (syntax_definition)
  (notation)
  (alias)
  (simproc)
  (unification_hint)
  (initialize)
  (hash_command)
  (decreasing_by)
  (termination_by)
  (where_declarations)
] @indent

; in terms, the lines after a `let` are inside of it
([
  (let
    value: (_) @indent
    body: (_))
  (have
    value: (_) @indent
    body: (_))
  (suffices
    value: (_) @indent
    body: (_))
]
  (#set! scope "header"))

; (the tactics after `classical` are inside of it, but not indented)
((tactic) @indent
  (#not-lua-match? @indent "^classical%s*\n"))

((custom_command) @indent
  (#not-eq? @indent ""))

((specification) @indent
  (#has-parent? @indent for while repeat))

[
  (parenthesized)
  (anonymous_constructor)
  (tactic_list)
] @indent

; (`def a := {` and `theorem a : p := calc` open only one scope)
([
  (list)
  (array)
  (structure_instance)
  (calc)
] @indent
  (#not-has-parent? @indent def theorem instance example local_definition))

((structure_instance) @indent
  (#lua-match? @indent "^{ *[^ \n]"))

((calc) @indent
  (#lua-match? @indent "^calc +[^ \n]"))

((fun) @indent
  (#not-has-parent? @indent
    application binary_operation def theorem instance example local_definition))

; (`foo fun x =>` opens only one scope, unless the `fun` is on a line of its own)
((application
  (fun) @indent) @_application
  (#lua-match? @_application "\n *fun"))

((binary_operation
  (fun) @indent) @_operation
  (#lua-match? @_operation "\n *fun"))

((application) @indent
  (#not-has-parent? @indent def theorem instance example local_definition))

; (`def a := Id.run do` opens only one scope)
((application
  argument: (_) @_last .) @indent
  (#has-parent? @indent def theorem instance example local_definition)
  (#not-kind-eq? @_last "do" "by" "fun"))

((binary_operation) @indent
  (#not-has-parent? @indent binary_operation def theorem instance example local_definition))

((binary_operation
  (_) @_last .) @indent
  (#has-parent? @indent def theorem instance example local_definition)
  (#not-kind-eq? @_last "do" "by" "fun"))

; the items after `· ` are indented by one level, and so are the lines that continue the first one
(tactic_block) @indent.always

[
  (where_declarations)
  (termination_by)
  (decreasing_by)
  (catch)
  (finally)
  "else"
  "}"
  "]"
  ")"
  "⟩"
] @outdent

; `@[inline]` on its own line
(local_definition
  (attributes)
  .
  name: (_) @outdent)

; the alternatives of `cases x with` are not indented
(with_clause
  (alternative) @outdent)

; blocks end with their indentation
[
  (by)
  (do)
  (tactic_block)
  (calc)
  (where_fields)
  (where_declarations)
  (match)
  (structure_instance)
  (try)
  (catch)
  (finally)
] @extend

[
  (structure
    "where")
  (inductive
    "where")
  (inductive
    (constructor))
  (def
    (alternative))
  (theorem
    (alternative))
  (instance
    (alternative))
  (local_definition
    (alternative))
] @extend

; these as well, if a block in them starts on a line of its own
([
  (if)
  (for)
  (while)
  (unless)
  (alternative)
  (catch)
] @extend
  (#lua-match? @extend "[ \n]do *\n"))

((if) @extend
  (#lua-match? @extend "[ \n]then *\n"))

((if) @extend
  (#lua-match? @extend "[ \n]else *\n"))

((repeat) @extend
  (#lua-match? @extend "^repeat *\n"))

([
  (alternative)
  (catch)
] @extend
  (#lua-match? @extend "[ \n]=> *\n"))

((alternative) @extend
  (#lua-match? @extend "[ \n]↦ *\n"))

; nothing follows a `deriving`
[
  (structure
    deriving: (_) @extend.prevent-once .)
  (inductive
    deriving: (_) @extend.prevent-once .)
]

[
  (string)
  (interpolated_string)
  (raw_string)
  (block_comment)
  (doc_comment)
  (module_doc_comment)
] @opaque

; Markdown in documentation is not reindented
[
  (doc_comment)
  (module_doc_comment)
] @indent.no-injection

; unfinished code
; (a missing term is an empty identifier)
((identifier) @extend
  (#eq? @extend ""))

; declarations without a value
[
  (def
    ":=" @extend .)
  (theorem
    ":=" @extend .)
  (instance
    ":=" @extend .)
  (example
    ":=" @extend .)
  (local_definition
    ":=" @extend .)
]

([
  (def
    ":" @indent @extend .)
  (theorem
    ":" @indent @extend .)
  (instance
    ":" @indent @extend .)
  (example
    ":" @indent @extend .)
  (local_definition
    ":" @indent @extend .)
]
  (#set! scope "header"))

[
  (def
    [
      (binders)
      (specification)
    ] @extend .)
  (theorem
    (binders) @extend .)
  (instance
    (binders) @extend .)
  (example
    (binders) @extend .)
  (local_definition
    (binders) @extend .)
]

; blocks without anything in them
[
  (for
    "do" .)
  (while
    "do" .)
  (unless
    "do" .)
  (if
    "else" .)
] @extend

(ERROR
  [
    "def"
    "theorem"
    "lemma"
    "abbrev"
    "instance"
    "example"
  ]) @indent @extend

(ERROR
  [
    ":="
    "←"
    "=>"
    "↦"
    "then"
    "else"
    "from"
    "by"
    "do"
    "calc"
    "try"
    "finally"
    "where"
    ","
  ] .) @indent @extend

(ERROR
  ":" .) @indent.always @extend

(ERROR
  "|"
  [
    "=>"
    "↦"
  ] @indent @extend .)

; `theorem a (x : A)`
(ERROR
  [
    "def"
    "theorem"
    "lemma"
    "abbrev"
    "instance"
    "example"
  ]
  (binders) @indent.always @extend .)

; (the brackets come from the scanner, so they are not a "(" in an `ERROR`)
((ERROR) @indent @extend
  (#lua-match? @indent "[%(%[{]$"))

((ERROR) @indent @extend
  (#lua-match? @indent "⟨$"))
