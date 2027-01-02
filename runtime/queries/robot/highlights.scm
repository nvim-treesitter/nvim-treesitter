[
  (comment)
  (extra_text)
] @comment @spell

(section_header) @markup.heading

[
  (setting_statement)
  (keyword_setting)
  (test_case_setting)
] @keyword

(scalar_variable
  (variable_name) @variable)

(list_variable
  (variable_name) @variable)

(dictionary_variable
  (variable_name) @variable)

(keyword_definition
  (name) @function)

(test_case_definition
  (name) @function)

(keyword_invocation
  (keyword) @function.call)

(ellipses) @punctuation.delimiter

(text_chunk) @string

(inline_python_expression) @string.special

[
  (scalar_variable)
  (list_variable)
  (dictionary_variable)
] @variable

; Imports
((setting_name) @keyword.import
  (#any-of? @keyword.import
    "Library" "library" "LIBRARY" "Resource" "resource" "RESOURCE" "Variables" "variables"
    "VARIABLES"))

(setting_statement
  name: (setting_name) @_name
  (arguments
    .
    (argument
      (text_chunk) @string.special.path))
  (#any-of? @_name "Resource" "resource" "RESOURCE" "Variables" "variables" "VARIABLES"))

; Control structures
[
  "FOR"
  "IN"
  "IN RANGE"
  "IN ENUMERATE"
  "IN ZIP"
  (break_statement)
  (continue_statement)
] @keyword.repeat

(for_statement
  "END" @keyword.repeat)

"WHILE" @keyword.repeat

"RETURN" @keyword.return

(while_statement
  "END" @keyword.repeat)

[
  "IF"
  "ELSE IF"
] @keyword.conditional

(if_statement
  "END" @keyword.conditional)

(if_statement
  (else_statement
    "ELSE" @keyword.conditional))

(inline_if_statement
  (inline_else_statement
    "ELSE" @keyword.conditional))

[
  "TRY"
  "EXCEPT"
  "FINALLY"
] @keyword.exception

(try_statement
  "END" @keyword.exception)

(try_statement
  (else_statement
    "ELSE" @keyword.exception))

; Extra captures for "Documentation" settings
(setting_statement
  name: (setting_name) @_name
  (arguments
    (argument
      (text_chunk) @spell @string.documentation))
  (#any-of? @_name "Documentation" "documentation" "DOCUMENTATION"))

(setting_statement
  name: (setting_name) @_name
  (arguments
    (continuation
      (argument
        (text_chunk) @spell @string.documentation)))
  (#any-of? @_name "Documentation" "documentation" "DOCUMENTATION"))

(keyword_setting
  name: (keyword_setting_name) @_name
  (arguments
    (argument
      (text_chunk) @spell @string.documentation))
  (#any-of? @_name "Documentation" "documentation" "DOCUMENTATION"))

(keyword_setting
  name: (keyword_setting_name) @_name
  (arguments
    (continuation
      (argument
        (text_chunk) @spell @string.documentation)))
  (#any-of? @_name "Documentation" "documentation" "DOCUMENTATION"))

(test_case_setting
  name: (test_case_setting_name) @_name
  (arguments
    (argument
      (text_chunk) @spell @string.documentation))
  (#any-of? @_name "Documentation" "documentation" "DOCUMENTATION"))

(test_case_setting
  name: (test_case_setting_name) @_name
  (arguments
    (continuation
      (argument
        (text_chunk) @spell @string.documentation)))
  (#any-of? @_name "Documentation" "documentation" "DOCUMENTATION"))
