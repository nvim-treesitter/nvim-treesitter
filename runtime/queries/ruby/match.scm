[
  (module)
  (class)
  (singleton_class)
  (if)
  (unless)
  (case)
  (case_match)
  (begin)
  (lambda)
] @match.scope

[
  (while)
  (until)
  (for)
  (do_block)
] @match.scope.loop

[
  (method)
  (singleton_method)
] @match.scope.function

[
  "module"
  "class"
  "elsif"
  "else"
  "case"
  "when"
  "begin"
  "ensure"
  "end"
] @match

"for" @match @match.loop

"def" @match @match.function

(if
  "if" @match)

(unless
  "unless" @match)

(while
  "while" @match @match.loop)

(until
  "until" @match @match.loop)

(rescue
  "rescue" @match)

(in_clause
  "in" @match)

(do_block
  "do" @match @match.loop)

(do
  "do" @match.loop)

(break
  "break" @match.loop)

(next
  "next" @match.loop)

(redo
  "redo" @match.loop)

(return
  "return" @match.function)

(do
  "end" @match.loop)

(do_block
  "end" @match.loop)

(method
  "end" @match.function)

(singleton_method
  "end" @match.function)
