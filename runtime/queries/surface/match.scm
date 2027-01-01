(tag
  (start_tag) @match
  (end_tag) @match) @match.scope

(component
  (start_component) @match
  (end_component) @match) @match.scope

(block) @match.scope

[
  (start_block)
  (subblock)
  (end_block)
] @match
