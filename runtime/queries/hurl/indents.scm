; indents.scm
[
  (json_object)
  (json_array)
] @indent

[
  "}"
  "]"
] @outdent

(xml_tag) @indent

(xml_close_tag) @outdent
