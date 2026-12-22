; Inject markdown in docstrings
((string_literal
  (content) @injection.content)
  .
  [
    (module_definition)
    (abstract_definition)
    (struct_definition)
    (function_definition)
    (macro_definition)
    (assignment)
    (const_statement)
    (open_tuple)
  ]
  (#set! injection.language "markdown"))

; Other expressions are only documented at statement level (not in, e.g., `f("a", x)`)...
([
  (source_file
    (string_literal
      (content) @injection.content)
    .
    [
      (call_expression)
      (identifier)
      (unary_expression)
    ])
  (block
    (string_literal
      (content) @injection.content)
    .
    [
      (call_expression)
      (identifier)
      (unary_expression)
    ])
]
  (#set! injection.language "markdown"))

; ...or as arguments of `@doc`
(macrocall_expression
  (macro_identifier
    (identifier) @_macro)
  [
    (macro_argument_list
      .
      (string_literal
        (content) @injection.content)
      .
      [
        (call_expression)
        (identifier)
        (unary_expression)
      ])
    (argument_list
      .
      (string_literal
        (content) @injection.content)
      .
      [
        (call_expression)
        (identifier)
        (unary_expression)
      ])
  ]
  (#eq? @_macro "doc")
  (#set! injection.language "markdown"))

; Inject comments
([
  (line_comment)
  (block_comment)
] @injection.content
  (#set! injection.language "comment"))

; Inject regex in r"..." and r"""...""" (e.g. r"hello\bworld")
(prefixed_string_literal
  prefix: (identifier) @_prefix
  (content) @injection.content
  (#eq? @_prefix "r")
  (#set! injection.language "regex"))

; Inject markdown in md"..." and md"""...""" (e.g. md"**Bold** and _Italics_")
(prefixed_string_literal
  prefix: (identifier) @_prefix
  (content) @injection.content
  (#eq? @_prefix "md")
  (#set! injection.language "markdown"))

; Inject bash in `...` and ```...``` (e.g. `git add --help`)
(command_literal
  (content) @injection.content
  (#set! injection.language "bash"))
