[
  (statement)
  (declVars)
  (declConsts)
  (declTypes)
  (declProc)
  (declArgs)
  (declUses)
  (declClass)
  (exprCall)
  (exprSubscript)
  (exprBrackets)
  (exprParens)
  (recInitializer)
  (arrInitializer)
  (defaultValue)
] @indent

[
  (block)
  (try)
  (repeat)
  (case)
] @indent

; a single statement on the line after "then", "else" or "do"
([
  (if
    then: (_) @indent)
  (ifElse
    then: (_) @indent)
  (while
    body: (_) @indent)
  (for
    body: (_) @indent)
  (foreach
    body: (_) @indent)
  (with
    body: (_) @indent)
]
  (#not-kind-eq? @indent "block")
  (#set! scope "header"))

; not for "else if"
((ifElse
  else: (_) @indent)
  (#not-kind-eq? @indent "block" "if" "ifElse")
  (#set! scope "header"))

[
  (kEnd)
  (kFinally)
  (kDo)
  (kUntil)
  (kExcept)
  (kThen)
  (declSection)
  "]"
  ")"
] @outdent

(case
  (kElse) @outdent)
