[
  "def"
  "extends"
  "package"
] @keyword

"assert" @keyword.debug

[
  "class"
  "interface"
  "@interface"
] @keyword.type

[
  "!in"
  "!instanceof"
  "as"
  "in"
  "instanceof"
  "new"
] @keyword.operator

[
  "case"
  "default"
  "else"
  "if"
  "switch"
] @keyword.conditional

[
  "catch"
  "finally"
  "try"
] @keyword.exception

(function_definition
  "def" @keyword.function)

(function_declaration
  "def" @keyword.function)

"import" @keyword.import

(groovy_import
  "as" @keyword.import)

(for_in_loop
  "in" @keyword.repeat)

[
  "for"
  "while"
  (break)
  (continue)
  "do"
] @keyword.repeat

"return" @keyword.return

[
  "true"
  "false"
] @boolean

(null) @constant.builtin

"this" @variable.builtin

[
  "int"
  "char"
  "short"
  "long"
  "boolean"
  "float"
  "double"
  "void"
] @type.builtin

[
  "final"
  "private"
  "protected"
  "public"
  "static"
  "synchronized"
] @keyword.modifier

; `final x = 1`, but not `final int x = 1`
(declaration
  (modifier
    "final" @keyword)
  .
  name: (identifier))

(groovy_import
  (modifier
    "static" @keyword.import))

(comment) @comment @spell

(shebang) @keyword.directive

(string) @string

(string
  (escape_sequence) @string.escape)

(string
  (interpolation
    "$" @punctuation.special))

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(interpolation
  [
    "{"
    "}"
  ] @punctuation.special)

[
  ":"
  ","
  "."
  "?."
  ".&"
  ".@"
  "*."
] @punctuation.delimiter

(number_literal) @number

(identifier) @variable

(groovy_package
  (qualified_name
    (identifier) @module))

; the last identifier is a class or a static member, unless it is followed by a wildcard
(groovy_import
  (qualified_name
    (identifier) @module
    .
    (identifier)))

(groovy_import
  (qualified_name
    (identifier) @module .)
  .
  (wildcard_import))

(groovy_import
  (qualified_name
    (identifier) @type)
  (#lua-match? @type "^[A-Z]"))

(label
  name: (identifier) @label)

((identifier) @constant
  (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$"))

[
  "%"
  "*"
  "/"
  "+"
  "-"
  "<<"
  ">>"
  ">>>"
  ".."
  "..<"
  "<..<"
  "<.."
  "<"
  "<="
  ">"
  ">="
  "=="
  "!="
  "<=>"
  "==="
  "!=="
  "=~"
  "==~"
  "&"
  "^"
  "|"
  "&&"
  "||"
  "?:"
  "++"
  "--"
  "!"
] @operator

(wildcard_import) @character.special

; spread values
(access_op
  [
    "*"
    "*:"
  ] @punctuation.special)

(string
  "/" @string)

(ternary_op
  ([
    "?"
    ":"
  ]) @keyword.conditional.ternary)

(map
  (map_item
    key: (identifier) @property))

(parameter
  type: (identifier) @type)

(parameter
  name: (identifier) @variable.parameter)

(generic_param
  name: (identifier) @type)

(declaration
  type: (identifier) @type)

(function_definition
  type: (identifier) @type)

(function_declaration
  type: (identifier) @type)

(class_definition
  name: (identifier) @type)

(class_definition
  superclass: (identifier) @type)

(generic_param
  superclass: (identifier) @type)

(type_with_generics
  (identifier) @type)

(array_type
  (identifier) @type)

(type_with_generics
  (generics
    (identifier) @type))

(generics
  [
    "<"
    ">"
  ] @punctuation.bracket)

(generic_parameters
  [
    "<"
    ">"
  ] @punctuation.bracket)

; TODO: Class literals with PascalCase
(declaration
  "=" @operator)

(assignment
  "=" @operator)

(function_call
  function: (identifier) @function.call)

(function_call
  function: (dotted_identifier
    (identifier) @function.method.call .))

(function_call
  (argument_list
    (map_item
      key: (identifier) @variable.parameter)))

(juxt_function_call
  function: (identifier) @function.call)

(juxt_function_call
  function: (dotted_identifier
    (identifier) @function.method.call .))

(juxt_function_call
  (argument_list
    (map_item
      key: (identifier) @variable.parameter)))

(function_definition
  function: (identifier) @function)

(function_declaration
  function: (identifier) @function)

(class_definition
  body: (closure
    [
      (function_definition
        function: (identifier) @function.method)
      (function_declaration
        function: (identifier) @function.method)
    ]))

(unary_op
  "new"
  (function_call
    function: [
      (identifier) @type
      (dotted_identifier
        (identifier) @type .)
    ]))

(annotation) @attribute

(annotation
  (identifier) @attribute)

(groovy_doc) @comment.documentation @spell

(groovy_doc
  [
    (groovy_doc_param)
    (groovy_doc_throws)
    (groovy_doc_tag)
  ] @string.special @nospell)

(groovy_doc
  (groovy_doc_param
    (identifier) @variable.parameter) @nospell)

(groovy_doc
  (groovy_doc_throws
    (identifier) @type @nospell))
