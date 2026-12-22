[
  (block)
  (do_block)
  (list)
  (map)
  (stab_clause)
  (tuple)
  (arguments)
] @indent

[
  ")"
  "]"
  "after"
  "catch"
  "else"
  "rescue"
  "}"
  "end"
] @outdent

; Elixir pipelines are not indented, but other binary operator chains are
((binary_operator
  operator: _ @_operator) @indent
  (#not-eq? @_operator "|>"))

[
  (charlist)
  (string)
] @opaque

; (but not other languages)
((sigil
  (sigil_name) @_name) @opaque
  (#not-any-of? @_name "F" "H" "J" "LVN" "Z" "j" "z"))

; Markdown in documentation is not reindented
(unary_operator
  operator: "@"
  operand: (call
    target: (identifier) @_name
    (arguments
      [
        (sigil)
        (string)
      ] @indent.no-injection))
  (#any-of? @_name "doc" "moduledoc" "shortdoc" "typedoc"))
