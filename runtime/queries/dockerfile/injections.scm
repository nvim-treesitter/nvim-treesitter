((comment) @injection.content
  (#set! injection.language "comment"))

; shell form of RUN, CMD, ENTRYPOINT, HEALTHCHECK CMD (not the marker line of a heredoc)
((_
  (shell_command) @injection.content .)
  (#set! injection.language "bash")
  (#set! injection.include-children))

((run_instruction
  (heredoc_block) @injection.content)
  (#set! injection.language "bash")
  (#set! injection.include-children))
