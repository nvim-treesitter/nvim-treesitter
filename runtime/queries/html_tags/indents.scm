; void elements have no content (but the node includes the following blank lines)
((element
  (start_tag
    (tag_name) @_not_void_element)) @indent @extend
  (#not-any-of? @_not_void_element
    "area" "base" "basefont" "bgsound" "br" "col" "command" "embed" "frame" "hr" "image" "img"
    "input" "isindex" "keygen" "link" "menuitem" "meta" "nextid" "param" "source" "track" "wbr"))

; attributes on the following lines
[
  (start_tag)
  (self_closing_tag)
] @indent

(element
  (end_tag) @outdent)

[
  ">"
  "/>"
] @outdent

(comment) @opaque

; an element without end tag is still open (script and style elements are not extended, so their end
; tag must not end the element around them)
(element
  (end_tag) @extend.prevent-once)

(ERROR
  (start_tag) @extend)

(ERROR
  (end_tag) @outdent)
