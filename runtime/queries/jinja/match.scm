[
  (if_block)
  (block_block)
  (macro_block)
  (filter_block)
  (call_block)
  (set_block)
  (with_block)
  (trans_block)
  (autoescape_block)
  (raw_block)
] @match.scope

(for_block) @match.scope.loop

(if_statement
  "if" @match)

(for_statement
  "for" @match)

(block_statement
  "block" @match)

(macro_statement
  "macro" @match)

(filter_statement
  "filter" @match)

(call_statement
  "call" @match)

(set_statement
  "set" @match)

(with_statement
  "with" @match)

(trans_statement
  "trans" @match)

(autoescape_statement
  "autoescape" @match)

[
  "elif"
  "endif"
  "endfor"
  "endblock"
  "endmacro"
  "endfilter"
  "endcall"
  "endset"
  "endwith"
  "endtrans"
  "endautoescape"
] @match

(else_statement
  "else" @match)

(raw_start) @match

(raw_end) @match
