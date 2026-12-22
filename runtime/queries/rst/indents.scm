; the lines of a list item are aligned with its text
(bullet_list
  (list_item
    (body) @anchor) @align @extend)

(enumerated_list
  (list_item
    (body) @anchor) @align @extend)

; the content of a directive is aligned with its name
(directive
  name: (type) @anchor) @align @extend

; definitions and continued fields are indented
(definition_list
  (list_item) @indent @extend)

(field) @indent

; literal text keeps its indentation
[
  (comment)
  (content)
  (literal_block)
] @opaque
