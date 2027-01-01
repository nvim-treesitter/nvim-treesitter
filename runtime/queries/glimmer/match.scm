(element_node
  (element_node_start) @match
  (element_node_end) @match) @match.scope

(block_statement) @match.scope

[
  (block_statement_start)
  (block_statement_end)
] @match
