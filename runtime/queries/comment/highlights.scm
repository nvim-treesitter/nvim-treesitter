((name) @comment.todo @nospell
  (#any-of? @comment.todo "TODO" "WIP"))

((name) @comment.note @nospell
  (#any-of? @comment.note "NOTE" "XXX" "INFO" "DOCS" "PERF" "TEST"))

((name) @comment.warning @nospell
  (#any-of? @comment.warning "HACK" "WARNING" "WARN" "FIX"))

((name) @comment.error @nospell
  (#any-of? @comment.error "FIXME" "BUG" "ERROR" "DEPRECATED"))

((tag
  (name) @_name
  ("(" @punctuation.bracket
    (user) @constant
    ")" @punctuation.bracket)?
  ":" @punctuation.delimiter)
  (#any-of? @_name
    "TODO" "WIP" "NOTE" "XXX" "INFO" "DOCS" "PERF" "TEST" "HACK" "WARNING" "WARN" "FIX" "FIXME"
    "BUG" "ERROR" "DEPRECATED"))

(issue) @number

(uri) @string.special.url @nospell
