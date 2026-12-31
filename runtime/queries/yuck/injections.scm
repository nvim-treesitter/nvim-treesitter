((comment) @injection.content
  (#set! injection.language "comment"))

((function_call
  name: (ident) @_name
  .
  (simplexpr)
  .
  (simplexpr
    (string
      [
        (string_fragment) @injection.content
        (_)
      ]+)))
  (#any-of? @_name "replace" "search" "matches" "captures")
  (#set! injection.language "regex"))

((function_call
  name: (ident) @_name
  .
  (simplexpr)
  .
  (simplexpr
    (string
      [
        (string_fragment) @injection.content
        (_)
      ]+)))
  (#eq? @_name "jq")
  (#set! injection.language "jq"))
