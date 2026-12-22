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

; Preserve payload whitespace when no injected-language indenter takes over.
(multiline_string) @opaque
