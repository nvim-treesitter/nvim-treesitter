; use only the first language, so that the input is not injected more than once
((test
  (header
    .
    (header_delimiter)
    .
    [
      (name)
      (attribute
        name: (attribute_name) @_other)
    ]*
    .
    (attribute
      name: (attribute_name) @_name
      parameter: (parameter) @injection.language))
  .
  (input) @injection.content)
  (#eq? @_name ":language")
  (#any-of? @_other ":cst" ":error" ":fail-fast" ":platform" ":skip"))

((output) @injection.content
  (#lua-match? @injection.content "^%d")
  (#set! injection.language "cst"))

((output) @injection.content
  (#not-lua-match? @injection.content "^%d")
  (#set! injection.language "tssexp"))
