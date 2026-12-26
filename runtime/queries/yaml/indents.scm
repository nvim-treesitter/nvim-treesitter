; a mapping pair with its value on the following lines
(block_mapping_pair
  value: (block_node)) @indent @extend

; a mapping pair without a value (yet)
(block_mapping_pair
  key: (_)
  !value) @indent @extend

(block_sequence_item) @indent

; a sequence item with a mapping continues on a new line
(block_sequence_item
  (block_node
    (block_mapping))) @extend

[
  (block_scalar)
  (ERROR)
] @opaque
