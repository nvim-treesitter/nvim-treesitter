(frontmatter
  [
    (content) @injection.content
    (_)
  ]+
  (#set! injection.language "yaml"))

((comment_tag) @injection.content
  (#set! injection.language "comment"))
