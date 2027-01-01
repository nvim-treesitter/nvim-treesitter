[
  (if_condition)
  (block_def)
] @match.scope

[
  (foreach_loop)
  (while_loop)
] @match.scope.loop

[
  (function_def)
  (macro_def)
] @match.scope.function

[
  (if)
  (elseif)
  (else)
  (endif)
  (block)
  (endblock)
] @match

[
  (function)
  (endfunction)
  (macro)
  (endmacro)
] @match @match.function

[
  (foreach)
  (endforeach)
  (while)
  (endwhile)
] @match @match.loop

(normal_command
  (identifier) @match.loop
  (#match? @match.loop "\\c^(break|continue)$"))

(normal_command
  (identifier) @match.function
  (#match? @match.function "\\c^return$"))
