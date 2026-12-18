(identifier) @type

[
  "any"
  "struct"
  "union"
] @keyword

"$" @variable.builtin

(struct_field
  key: (_) @keyword)

(union_field
  key: (_) @keyword)

[
  "?"
  "[]"
  "{:}"
] @type

[
  "bool"
  "bytes"
  "int"
  "float"
] @constant.builtin

(doc_comment) @comment.documentation

"=" @operator

[
  ","
  ":"
] @punctuation.delimiter

[
  "{"
  "}"
] @punctuation.bracket
