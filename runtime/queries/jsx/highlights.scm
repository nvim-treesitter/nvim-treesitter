(jsx_element
  open_tag: (jsx_opening_element
    [
      "<"
      ">"
    ] @tag.delimiter))

(jsx_element
  close_tag: (jsx_closing_element
    [
      "</"
      ">"
    ] @tag.delimiter))

(jsx_self_closing_element
  [
    "<"
    "/>"
  ] @tag.delimiter)

(jsx_attribute
  (property_identifier) @tag.attribute)

(jsx_opening_element
  name: (identifier) @tag.builtin)

(jsx_closing_element
  name: (identifier) @tag.builtin)

(jsx_self_closing_element
  name: (identifier) @tag.builtin)

; Handle names with a namespace - <svg:a xlink:href="x">
(jsx_namespace_name
  (identifier) @tag)

(jsx_attribute
  (jsx_namespace_name
    (identifier) @tag.attribute))

(jsx_opening_element
  ((identifier) @tag
    (#lua-match? @tag "^[A-Z]")))

; Handle the dot operator effectively - <My.Component>
(jsx_opening_element
  (member_expression
    (identifier) @tag.builtin
    (property_identifier) @tag))

(jsx_closing_element
  ((identifier) @tag
    (#lua-match? @tag "^[A-Z]")))

; Handle the dot operator effectively - </My.Component>
(jsx_closing_element
  (member_expression
    (identifier) @tag.builtin
    (property_identifier) @tag))

(jsx_self_closing_element
  ((identifier) @tag
    (#lua-match? @tag "^[A-Z]")))

; Handle the dot operator effectively - <My.Component />
(jsx_self_closing_element
  (member_expression
    (identifier) @tag.builtin
    (property_identifier) @tag))

(html_character_reference) @tag

(jsx_text) @spell

(html_character_reference) @character.special

; Take the tag name from the closing element: a match that has captured the opening
; element blocks all later captures until its element ends.
((jsx_element
  (jsx_text) @markup.heading
  (jsx_closing_element
    name: (identifier) @_tag))
  (#eq? @_tag "title"))

((jsx_element
  (jsx_text) @markup.heading.1
  (jsx_closing_element
    name: (identifier) @_tag))
  (#eq? @_tag "h1"))

((jsx_element
  (jsx_text) @markup.heading.2
  (jsx_closing_element
    name: (identifier) @_tag))
  (#eq? @_tag "h2"))

((jsx_element
  (jsx_text) @markup.heading.3
  (jsx_closing_element
    name: (identifier) @_tag))
  (#eq? @_tag "h3"))

((jsx_element
  (jsx_text) @markup.heading.4
  (jsx_closing_element
    name: (identifier) @_tag))
  (#eq? @_tag "h4"))

((jsx_element
  (jsx_text) @markup.heading.5
  (jsx_closing_element
    name: (identifier) @_tag))
  (#eq? @_tag "h5"))

((jsx_element
  (jsx_text) @markup.heading.6
  (jsx_closing_element
    name: (identifier) @_tag))
  (#eq? @_tag "h6"))

((jsx_element
  (jsx_text) @markup.strong
  (jsx_closing_element
    name: (identifier) @_tag))
  (#any-of? @_tag "strong" "b"))

((jsx_element
  (jsx_text) @markup.italic
  (jsx_closing_element
    name: (identifier) @_tag))
  (#any-of? @_tag "em" "i"))

((jsx_element
  (jsx_text) @markup.strikethrough
  (jsx_closing_element
    name: (identifier) @_tag))
  (#any-of? @_tag "s" "del"))

((jsx_element
  (jsx_text) @markup.underline
  (jsx_closing_element
    name: (identifier) @_tag))
  (#eq? @_tag "u"))

((jsx_element
  (jsx_text) @markup.raw
  (jsx_closing_element
    name: (identifier) @_tag))
  (#any-of? @_tag "code" "kbd"))

((jsx_element
  (jsx_text) @markup.link.label
  (jsx_closing_element
    name: (identifier) @_tag))
  (#eq? @_tag "a"))

((jsx_attribute
  (property_identifier) @_attr
  (string
    (string_fragment) @string.special.url))
  (#any-of? @_attr "href" "src"))

((jsx_element) @_jsx_element
  (#set! @_jsx_element bo.commentstring "{/* %s */}"))

((jsx_attribute) @_jsx_attribute
  (#set! @_jsx_attribute bo.commentstring "// %s"))
