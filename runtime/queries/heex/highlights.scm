; HEEx delimiters
[
  "/>"
  "<!"
  "<"
  "</"
  "</:"
  "<:"
  ">"
] @tag.delimiter

[
  "%>"
  "<%"
  "<%%="
  "<%="
  "{"
  "}"
] @punctuation.special

; HEEx operators are highlighted as such
"=" @operator

; HEEx inherits the DOCTYPE tag from HTML
(doctype) @keyword.directive

; HEEx comments are highlighted as such
(comment) @comment @spell

(comment
  "%>" @comment)

; HEEx tags and slots are highlighted as HTML
[
  (tag_name)
  (slot_name)
] @tag

; HEEx attributes are highlighted as HTML attributes
(attribute_name) @tag.attribute

[
  (attribute_value)
  (quoted_attribute_value)
] @string

; HEEx components are highlighted as tags (with a module)
(component_name
  [
    (module) @module
    (function) @tag
    "." @punctuation.delimiter
  ])
