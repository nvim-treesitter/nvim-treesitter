[
  (module_definition)
  (if_statement)
  (try_statement)
  (let_statement)
  (compound_statement)
  (quote_statement)
  (struct_definition)
  (abstract_definition)
  (primitive_definition)
] @match.scope

[
  (for_statement)
  (while_statement)
] @match.scope.loop

[
  (function_definition)
  (macro_definition)
  (do_clause)
] @match.scope.function

(if_statement
  "if" @match)

(for_statement
  "for" @match @match.loop)

[
  "module"
  "baremodule"
  "elseif"
  "else"
  "try"
  "catch"
  "finally"
  "let"
  "begin"
  "quote"
  "struct"
  "abstract"
  "primitive"
  "end"
] @match

[
  "function"
  "macro"
  "do"
] @match @match.function

"while" @match @match.loop

(break_statement) @match.loop

(continue_statement) @match.loop

(return_statement
  "return" @match.function)

(for_statement
  "end" @match.loop)

(while_statement
  "end" @match.loop)

(function_definition
  "end" @match.function)

(macro_definition
  "end" @match.function)

(do_clause
  "end" @match.function)
