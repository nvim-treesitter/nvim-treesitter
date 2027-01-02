; inherits: go

(component_declaration
  name: (component_identifier) @function)

[
  (tag_start)
  (tag_end)
  (self_closing_tag)
  "style"
] @tag

(doctype) @constant

(attribute
  name: (attribute_name) @tag.attribute)

(attribute
  value: (quoted_attribute_value) @string)

(element_text) @spell

(css_identifier) @function

(css_property
  name: (css_property_name) @property)

(css_property
  value: (css_property_value) @string)

(expression
  [
    "{"
    "}"
  ] @punctuation.special)

(script_go_expression
  [
    "{{"
    "}}"
  ] @punctuation.special)

(dynamic_class_attribute_value
  [
    "{"
    "}"
  ] @punctuation.special)

(component_import
  name: (component_identifier) @function.call)

(component_render) @function.call

(element_comment) @comment @spell

[
  "<"
  ">"
  "</"
  "/>"
  "<!"
] @tag.delimiter

"@" @operator

[
  "templ"
  "css"
  "script"
] @keyword

(script_tag_start
  "script" @tag)

(script_tag_end
  "script" @tag)

(self_closing_script_tag
  "script" @tag)
