(identifier) @type

[
  "struct"
  "union"
] @keyword.type

"$" @variable.builtin

(struct_field
  key: (_) @variable.member)

(union_field
  key: (_) @variable.member)

[
  "?"
  "[]"
  "{:}"
] @type

[
  "any"
  "bool"
  "bytes"
  "int"
  "float"
] @type.builtin

(doc_comment) @comment.documentation @spell

"=" @operator

[
  ","
  ":"
] @punctuation.delimiter

[
  "{"
  "}"
] @punctuation.bracket
