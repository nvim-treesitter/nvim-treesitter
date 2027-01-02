[
  (element_node
    (element_node_start))
  (element_node_void)
  (block_statement
    (block_statement_start))
  (mustache_statement)
] @indent

[
  ">"
  "/>"
  "</"
  "{{/"
  "}}"
] @outdent

(mustache_statement
  (helper_invocation
    helper: (identifier) @_identifier
    (#eq? @_identifier "else"))) @outdent

(mustache_statement
  ((identifier) @_identifier
    (#eq? @_identifier "else"))) @outdent

(comment_statement) @opaque
