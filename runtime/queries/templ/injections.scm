; inherits: go

((element_comment) @injection.content
  (#set! injection.language "comment"))

((script_block_text) @injection.content
  (#set! injection.language "javascript"))

; Go expressions split the script into several text nodes
(script_element
  [
    (script_element_text) @injection.content
    (_)
  ]+
  (#set! injection.language "javascript"))

((style_element_text) @injection.content
  (#set! injection.language "css"))
