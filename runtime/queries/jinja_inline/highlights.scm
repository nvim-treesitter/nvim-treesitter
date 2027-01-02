"#" @punctuation.special

(string_literal) @string

(number_literal) @number

(float_literal) @number.float

(boolean_literal) @boolean

(null_literal) @constant.builtin

(comment) @comment @spell

[
  ","
  "."
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "<"
  ">"
] @punctuation.bracket

(binary_operator) @operator

((binary_operator) @keyword.operator
  (#any-of? @keyword.operator "and" "in" "is" "not" "or"))

[
  "block"
  "with"
  "filter"
  "set"
  "trans"
  "pluralize"
  "autoescape"
  "call"
] @keyword

[
  (endtrans_statement)
  (endblock_statement)
  (endwith_statement)
  (endfilter_statement)
  (endcall_statement)
  (endset_statement)
  (endautoescape_statement)
] @keyword

[
  "macro"
  (endmacro_statement)
] @keyword.function

"required" @keyword.modifier

(do_statement
  "do" @keyword)

[
  "include"
  "import"
  "from"
  "extends"
  "as"
  (attribute_ignore)
] @keyword.import

(attribute_context
  _ @keyword.import)

(identifier) @variable

[
  "if"
  "elif"
  (else_statement)
  (endif_statement)
] @keyword.conditional

(ternary_expression
  "else" @keyword.conditional)

[
  "for"
  "in"
  "recursive"
  "continue"
  "break"
  (endfor_statement)
] @keyword.repeat

(function_call
  (identifier) @function.call)

(macro_statement
  (function_call
    (identifier) @function))

(arg
  (identifier) @variable.parameter)

(macro_statement
  (function_call
    (arg
      .
      (expression
        (binary_expression
          (unary_expression
            (primary_expression
              (identifier) @variable.parameter)))))))

(primary_expression
  "."
  (identifier) @variable.member)

(assignment_expression
  "."
  (identifier)+ @variable.member)

; jinja filters
(binary_expression
  (binary_operator) @_operator
  (unary_expression
    (primary_expression
      (identifier) @function.call))
  (#eq? @_operator "|"))

(filter_statement
  (expression
    (binary_expression
      [
        (unary_expression
          (primary_expression
            (identifier) @function.call))
        (binary_expression
          (unary_expression
            (primary_expression
              (identifier) @function.call)))
      ])))

(inline_trans
  "_" @function.builtin)

"debug" @keyword.debug

(raw_end) @keyword

(raw_body) @markup.raw.block @nospell

(builtin_test
  [
    "boolean"
    "even"
    "mapping"
    "sequence"
    "callable"
    "integer"
    "string"
    "defined"
    "filter"
    "iterable"
    "none"
    "test"
    "divisibleby"
    "float"
    "number"
    "lower"
    "odd"
    "undefined"
    "escaped"
    "sameas"
    "upper"
  ] @function.builtin)

(builtin_test
  [
    "in"
    "ne"
    "le"
    "eq"
    "ge"
    "gt"
    "lt"
  ] @keyword.operator)
