((content) @injection.content
  (#set! injection.language "html")
  (#set! injection.combined))

((code) @injection.content
  (#set! injection.language "ruby")
  (#set! injection.combined))

(comment_directive
  (comment) @injection.content
  (#set! injection.language "comment"))
