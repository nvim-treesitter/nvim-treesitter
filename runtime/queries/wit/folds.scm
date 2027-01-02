(body) @fold

(body
  [
    (use_item)
    (import_item)
  ])+ @fold

[
  (block_comment)+
  (line_comment)+
] @fold
