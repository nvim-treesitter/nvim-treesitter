[
  (if_statement)
  (switch_statement)
  (try_statement)
  (class_definition)
  (properties)
  (methods)
  (events)
  (enumeration)
] @match.scope

[
  (for_statement)
  (while_statement)
] @match.scope.loop

(function_definition) @match.scope.function

[
  "if"
  "elseif"
  "else"
  "switch"
  "case"
  "otherwise"
  "try"
  "catch"
  "classdef"
  "properties"
  "methods"
  "events"
  "enumeration"
] @match

[
  "function"
  "endfunction"
] @match @match.function

[
  "for"
  "parfor"
  "while"
] @match @match.loop

("end" @match
  (#not-has-parent? @match end_keyword))

(break_statement) @match.loop

(continue_statement) @match.loop

(return_statement) @match.function

(for_statement
  "end" @match.loop)

(while_statement
  "end" @match.loop)

(function_definition
  "end" @match.function)
