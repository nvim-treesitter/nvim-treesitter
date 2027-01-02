(string) @string

(lang_tag) @label

[
  "_:"
  (namespace)
] @module

(iri_reference) @string.special.url

(prefixed_name) @variable

(blank_node_label) @variable

"a" @constant.builtin

(integer) @number

[
  (decimal)
  (double)
] @number.float

(boolean_literal) @boolean

[
  "BASE"
  "PREFIX"
  "@prefix"
  "@base"
] @keyword

[
  "."
  ","
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  (anon)
] @punctuation.bracket

(comment) @comment @spell

(echar) @string.escape

(rdf_literal
  "^^" @punctuation.delimiter
  datatype: (_
    [
      "<"
      ">"
      (namespace)
    ] @type) @type)
