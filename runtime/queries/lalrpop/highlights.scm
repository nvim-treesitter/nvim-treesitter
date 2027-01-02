(comment) @comment @spell

[
  "grammar"
  "extern"
  "match"
  "else"
] @keyword

[
  "type"
  "enum"
] @keyword.type

[
  "pub"
  (mut)
] @keyword.modifier

[
  "+"
  "*"
  "?"
  "="
  "&"
] @operator

(binding_symbol
  name: (identifier) @variable)

(annotation
  "#" @punctuation.special)

(grammar_parameter
  (identifier) @variable.parameter)

(associated_type
  (identifier) @type)

(parametrized_type
  (path
    (identifier) @type))

(bare_symbol
  (macro
    (macro_id) @type))

(bare_symbol
  (identifier) @type)

(nonterminal_name
  (macro_id) @type.definition)

(nonterminal_name
  (identifier) @type.definition)

(nonterminal
  (type_ref) @type)

[
  "("
  ")"
  "["
  "]"
  "}"
  "{"
  ">"
  "<"
] @punctuation.bracket

[
  ";"
  ":"
  "::"
  ","
  ; TODO: inaccessible node
  ; =>
  "=>@L"
  "=>@R"
] @punctuation.delimiter

(lifetime
  "'" @attribute)

(lifetime
  (identifier) @attribute)

(lifetime
  (identifier) @attribute.builtin
  (#any-of? @attribute.builtin "static" "_"))

(string_literal) @string

(regex_literal) @string.regexp

(annotation
  (id) @attribute)
