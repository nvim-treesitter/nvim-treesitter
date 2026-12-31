((comment) @injection.content
  (#set! injection.language "comment"))

((gap_expression) @injection.content
  (#set! injection.language "gap"))

(test_case
  [
    (input_line) @injection.content
    "> "
    (output_line)
  ]+
  (#set! injection.language "gap"))
