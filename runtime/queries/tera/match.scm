[
  (if_statement)
  (block_statement)
  (macro_statement)
  (raw_statement)
  (filter_statement)
] @match.scope

(for_statement) @match.scope.loop

[
  "elif"
  "else"
  "endif"
  "block"
  "endblock"
  "macro"
  "endmacro"
  "raw"
  "endraw"
  "endfilter"
] @match

[
  "for"
  "endfor"
] @match @match.loop

(if_statement
  "if" @match)

(filter_statement
  "filter" @match)

(for_break_statement
  "break" @match.loop)

(for_continue_statement
  "continue" @match.loop)
