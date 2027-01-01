[
  (record_definition)
  (if_statement)
  (case_statement)
  (block_statement)
  (package_declaration)
  (package_body)
] @match.scope

(loop_statement) @match.scope.loop

(subprogram_body) @match.scope.function

(record_definition
  .
  "record" @match)

(if_statement
  .
  "if" @match)

(case_statement
  .
  "case" @match)

(loop_statement
  "loop" @match
  (sequence_of_statements))

[
  "elsif"
  "else"
  "declare"
  "begin"
  "exception"
  "for"
  "while"
  "end"
] @match

(case_statement_alternative
  "when" @match)

(exception_handler
  "when" @match)

(package_declaration
  .
  "package" @match)

(package_body
  .
  "package" @match)

(exit_statement
  "exit" @match.loop)

(simple_return_statement
  "return" @match.function)

[
  "for"
  "while"
] @match.loop

(loop_statement
  .
  "loop" @match.loop)

(loop_statement
  (loop_label)
  .
  "loop" @match.loop)

(loop_statement
  "end" @match.loop)

(subprogram_body
  [
    "begin"
    "end"
  ] @match.function)
