((ifElse) @match.scope
  (#not-has-parent? @match.scope ifElse))

[
  (if)
  (block)
  (case)
  (try)
  (declClass)
  (asm)
  (declSection)
] @match.scope

[
  (for)
  (while)
  (repeat)
] @match.scope.loop

[
  (kIf)
  (kThen)
  (kElse)
  (kBegin)
  (kCase)
  (kTry)
  (kExcept)
  (kFinally)
  (kClass)
  (kRecord)
  (kObject)
  (kInterface)
  (kAsm)
  (kEnd)
] @match

[
  (kRepeat)
  (kUntil)
  (kFor)
  (kWhile)
] @match @match.loop

(kDo) @match.loop

(statement
  (identifier) @match.loop
  (#match? @match.loop "\\c^(break|continue)$"))
