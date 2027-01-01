[
  (if_statement)
  (unless_statement)
  (case_statement)
  (capture_statement)
  (comment)
  (raw_statement)
] @match.scope

[
  (for_loop_statement)
  (tablerow_statement)
] @match.scope.loop

[
  "unless"
  "endunless"
  "if"
  "elsif"
  "else"
  "endif"
  "case"
  "when"
  "endcase"
  "capture"
  "endcapture"
  "comment"
  "endcomment"
  "raw"
  "endraw"
] @match

[
  "for"
  "endfor"
  "tablerow"
  "endtablerow"
] @match @match.loop

(break_statement) @match.loop

(continue_statement) @match.loop
