; c_sharp queries copied from before the tree-sitter-c-sharp 0.25 update, since razor
; still bundles tree-sitter-c-sharp 0.23; restore `; inherits: c_sharp` once it updates
((comment) @injection.content
  (#set! injection.language "comment"))

([
  (html_comment)
  (razor_comment)
] @injection.content
  (#set! injection.language "comment"))

((element) @injection.content
  (#set! injection.language "html")
  (#set! injection.combined))
