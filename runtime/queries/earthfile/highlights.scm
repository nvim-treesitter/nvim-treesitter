(string_array
  "," @punctuation.delimiter)

(string_array
  [
    "["
    "]"
  ] @punctuation.bracket)

[
  "ADD"
  "ARG"
  "AS LOCAL"
  "BUILD"
  "CACHE"
  "CMD"
  "COPY"
  "DO"
  "ENTRYPOINT"
  "ENV"
  "EXPOSE"
  "FROM DOCKERFILE"
  "FROM"
  "GIT CLONE"
  "HEALTHCHECK"
  "HOST"
  "IMPORT"
  "LABEL"
  "LET"
  "LOCALLY"
  "ONBUILD"
  "PIPELINE"
  "PROJECT"
  "RUN"
  "SAVE ARTIFACT"
  "SAVE IMAGE"
  "SET"
  "SHELL"
  "STOPSIGNAL"
  "TRIGGER"
  "USER"
  "VERSION"
  "VOLUME"
  "WORKDIR"
] @keyword

[
  "COMMAND"
  "FUNCTION"
] @keyword.function

(healthcheck_command
  "NONE" @constant.builtin)

(for_command
  [
    "FOR"
    "IN"
    "END"
  ] @keyword.repeat)

(if_command
  [
    "IF"
    "END"
  ] @keyword.conditional)

(elif_block
  "ELSE IF" @keyword.conditional)

(else_block
  "ELSE" @keyword.conditional)

(import_command
  [
    "IMPORT"
    "AS"
  ] @keyword.import)

(try_command
  [
    "TRY"
    "CATCH"
    "FINALLY"
    "END"
  ] @keyword.exception)

(wait_command
  [
    "WAIT"
    "END"
  ] @keyword.coroutine)

(with_docker_command
  [
    "WITH DOCKER"
    "END"
  ] @keyword)

[
  (comment)
  (line_continuation_comment)
] @comment @spell

[
  (target_ref)
  (target_artifact)
] @function

(function_ref) @function.call

(target
  (identifier) @function)

[
  (double_quoted_string)
  (single_quoted_string)
] @string

(unquoted_string) @string.special

(escape_sequence) @string.escape

(variable) @variable

(expansion
  [
    "$"
    "{"
    "}"
    "("
    ")"
  ] @punctuation.special)

(build_arg
  [
    "--"
    (variable)
  ] @variable.parameter)

(options
  (_) @property)

"=" @operator

(line_continuation) @punctuation.special
