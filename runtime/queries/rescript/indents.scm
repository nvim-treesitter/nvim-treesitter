[
  (block)
  (call_expression)
  (function)
  (function_type_parameters)
  (jsx_element)
  (jsx_fragment)
  (jsx_self_closing_element)
  (let_declaration)
  (object_type)
  (parenthesized_expression)
  (record)
  (record_type)
  (switch_match)
] @indent

[
  ")"
  "}"
  (jsx_closing_element)
] @outdent

(jsx_self_closing_element
  "/" @outdent)

; </> is three tokens
(jsx_fragment
  "<"
  "<" @outdent)

[
  (line_comment)
  (block_comment)
] @opaque
