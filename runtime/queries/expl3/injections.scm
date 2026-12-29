((line_comment) @injection.content
  (#set! injection.language "comment"))

((function) @_function
  .
  (curly_group) @injection.content
  (#any-of? @_function "\\lua_now:n" "\\lua_now:e" "\\lua_shipout:n" "\\lua_shipout_e:n")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.include-children)
  (#set! injection.language "lua"))
