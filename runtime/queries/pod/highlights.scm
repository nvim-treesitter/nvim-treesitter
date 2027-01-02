; A highlight file for nvim-treesitter to use
[
  (pod_command)
  (command)
  (cut_command)
  (begin_command)
  (end_command)
  (for_command)
] @keyword

((command_paragraph
  (command) @keyword
  (content) @string)
  (#not-eq? @keyword "=item")
  (#set! priority 99))

(command_paragraph
  (command) @keyword
  (#eq? @keyword "=head1")
  (content) @markup.heading.1)

(command_paragraph
  (command) @keyword
  (#eq? @keyword "=head2")
  (content) @markup.heading.2)

(command_paragraph
  (command) @keyword
  (#eq? @keyword "=head3")
  (content) @markup.heading.3)

(command_paragraph
  (command) @keyword
  (#eq? @keyword "=head4")
  (content) @markup.heading.4)

(command_paragraph
  (command) @keyword
  (#eq? @keyword "=head5")
  (content) @markup.heading.5)

(command_paragraph
  (command) @keyword
  (#eq? @keyword "=head6")
  (content) @markup.heading.6)

(command_paragraph
  (command) @keyword
  (#lua-match? @keyword "^=over")
  (content) @number)

(command_paragraph
  (command) @markup.list
  (#eq? @markup.list "=item"))

(command_paragraph
  (command) @keyword
  (#lua-match? @keyword "^=encoding")
  (content) @string.special)

(verbatim_paragraph
  (content) @markup.raw.block)

(interior_sequence
  (sequence_letter) @character
  [
    "<"
    ">"
  ] @punctuation.bracket)

(interior_sequence
  (sequence_letter) @character
  (#eq? @character "B")
  (content) @markup.strong)

(interior_sequence
  (sequence_letter) @character
  (#eq? @character "C")
  (content) @markup.raw)

(interior_sequence
  (sequence_letter) @character
  (#eq? @character "F")
  (content) @string.special.path)

(interior_sequence
  (sequence_letter) @character
  (#eq? @character "I")
  (content) @markup.italic)

(interior_sequence
  (sequence_letter) @character
  (#eq? @character "L")
  (content) @string.special.url)

(interior_sequence
  (sequence_letter) @character
  (#eq? @character "X")
  (content) @markup.link)

(escape_sequence
  (content) @string.escape)
