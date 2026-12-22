((comment) @injection.content
  (#set! injection.language "comment"))

((asmBody) @injection.content
  (#set! injection.language "asm")
  (#set! injection.include-children))
