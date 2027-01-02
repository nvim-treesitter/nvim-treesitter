(core) @function.builtin

(io) @function.builtin

(operator) @operator

(control_flow) @keyword

((control_flow) @keyword.conditional
  (#any-of? @keyword.conditional
    "IF" "THEN" "ELSE" "CASE" "OF" "ENDOF" "ENDCASE" "if" "then" "else" "case" "of" "endof"
    "endcase"))

((control_flow) @keyword.repeat
  (#any-of? @keyword.repeat
    "BEGIN" "UNTIL" "WHILE" "REPEAT" "AGAIN" "DO" "?DO" "LOOP" "+LOOP" "UNLOOP" "LEAVE" "begin"
    "until" "while" "repeat" "again" "do" "?do" "loop" "+loop" "unloop" "leave"))

((control_flow) @keyword.return
  (#any-of? @keyword.return "EXIT" "exit"))

(word) @variable

((word) @constant
  (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$"))

(word_definition
  .
  (start_definition)
  .
  (word) @function)

(number) @number

(number
  (float_number) @number.float)

(number
  (character_literal) @character)

(string) @string

[
  (start_definition)
  (end_definition)
] @punctuation.delimiter

(comment) @comment @spell
