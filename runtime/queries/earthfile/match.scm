[
  (if_command)
  (try_command)
  (wait_command)
  (with_docker_command)
] @match.scope

(for_command) @match.scope.loop

[
  "IF"
  "ELSE IF"
  "ELSE"
  "FOR"
  "TRY"
  "CATCH"
  "FINALLY"
  "WAIT"
  "WITH DOCKER"
  "END"
] @match
