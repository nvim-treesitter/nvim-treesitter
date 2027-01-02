(identifier) @type

[
  "graph"
  "digraph"
  "subgraph"
  "node"
  "edge"
] @keyword

"strict" @keyword.modifier

(string_literal) @string

(number_literal) @number

[
  (edgeop)
  (operator)
] @operator

(port
  (operator) @punctuation.delimiter)

[
  ","
  ";"
] @punctuation.delimiter

[
  "{"
  "}"
  "["
  "]"
  "<"
  ">"
] @punctuation.bracket

(subgraph
  id: (id
    (identifier) @module))

(attribute
  name: (id
    (identifier) @property))

(attribute
  value: (id
    (identifier) @string))

(comment) @comment @spell

(preproc) @keyword.directive
