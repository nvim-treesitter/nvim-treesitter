((template_content) @injection.content
  (#set! injection.language "html")
  (#set! injection.combined))

(javascript_statement
  [
    (js_content) @injection.content
    _
  ]+
  (#set! injection.language "javascript"))

(schema_statement
  [
    (json_content) @injection.content
    _
  ]+
  (#set! injection.language "json"))

(style_statement
  [
    (style_content) @injection.content
    _
  ]+
  (#set! injection.language "css"))

((front_matter) @injection.content
  (#set! injection.language "yaml")
  (#offset! @injection.content 1 0 -1 0)
  (#set! injection.include-children))

((comment) @injection.content
  (#set! injection.language "comment"))
