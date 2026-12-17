; the content of an environment, but not of the document
((generic_environment
  (begin
    name: (curly_group_text
      (text) @_name))) @indent
  (#not-eq? @_name "document"))

[
  (brack_group)
  (brack_group_argc)
  (brack_group_key_value)
  (brack_group_text)
  (curly_group)
  (curly_group_text_list)
  (displayed_equation)
  (enum_item)
  (math_environment)
] @indent

; a delimiter with a size command counts in addition to an environment opening on the same line
(math_delimiter) @indent.always

(math_delimiter
  right_command: _ @outdent)

; `\end{...}\right.` on one line closes both
((math_delimiter
  (_
    (end
      "\\end" @outdent))
  .
  right_command: _) @_delimiter
  (#lua-match? @_delimiter "\\end{[%a*]+}[ \t]*\\right"))

[
  (end)
  "\\]"
  "]"
  "}"
] @outdent

[
  (comment_environment)
  (listing_environment)
  (minted_environment)
  (verbatim_environment)
] @opaque

; unfinished code
((ERROR
  (begin
    name: (curly_group_text
      (text) @_name)) @indent @extend)
  (#not-eq? @_name "document"))

(ERROR
  [
    "\\["
    "{"
    "["
  ] @indent @extend)

(ERROR
  "\\end" @outdent)
