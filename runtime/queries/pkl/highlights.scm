(identifier) @variable

(qualifiedAccessExpr
  (identifier) @function.method.call
  .
  (argumentList))

(qualifiedAccessExpr
  (identifier) @variable.member .)

; Operators
[
  "??"
  "="
  "<"
  ">"
  "!"
  "=="
  "!="
  "<="
  ">="
  "&&"
  "||"
  "+"
  "-"
  "**"
  "*"
  "/"
  "~/"
  "%"
  "|>"
  "..."
  "...?"
  "!!"
  "|"
] @operator

(memberPredicate
  [
    "[["
    "]]"
  ] @punctuation.bracket)

[
  ","
  ":"
  "."
  "?."
  "->"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

; Types
(clazz
  (identifier) @type.definition)

(typeAlias
  (identifier) @type.definition)

((identifier) @type
  (#lua-match? @type "^[A-Z]"))

(typeArgumentList
  [
    "<"
    ">"
  ] @punctuation.bracket)

(typeParameterList
  [
    "<"
    ">"
  ] @punctuation.bracket)

; Annotations
"@" @attribute

(annotation
  (qualifiedIdentifier
    (identifier) @attribute .))

; Method definitions
(classMethod
  (methodHeader
    (identifier) @function.method))

(objectMethod
  (methodHeader
    (identifier) @function.method))

; Identifiers
(classProperty
  (identifier) @property)

(objectProperty
  (identifier) @property)

(parameterList
  (typedIdentifier
    (identifier) @variable.parameter))

(objectBodyParameters
  (typedIdentifier
    (identifier) @variable.parameter))

; Literals
[
  (stringConstant)
  (slStringLiteralExpr)
  (mlStringLiteralExpr)
] @string

[
  (escapeSequence)
  (mlStringContinuation)
] @string.escape

(thisType) @type.builtin

(intLiteralExpr) @number

(floatLiteralExpr) @number.float

(stringInterpolation
  [
    "\\("
    "\\#("
    "\\##("
    "\\###("
    "\\####("
    "\\#####("
    "\\######("
  ] @punctuation.special
  ")" @punctuation.special)

(nullableType
  "?" @punctuation.special)

[
  (lineComment)
  (blockComment)
] @comment @spell

(docComment) @comment.documentation @spell

(shebangComment) @keyword.directive

; Keywords
"let" @keyword

"for" @keyword.repeat

"function" @keyword.function

[
  "as"
  "in"
  "is"
  "new"
] @keyword.operator

[
  "typealias"
  "class"
  "module"
] @keyword.type

[
  "import"
  "import*"
  "amends"
  "extends"
] @keyword.import

(importClause
  "as" @keyword.import)

(importGlobClause
  "as" @keyword.import)

(classExtendsClause
  "extends" @keyword)

[
  "when"
  "if"
  "else"
] @keyword.conditional

[
  (modifier)
  "abstract"
  "external"
  "out"
] @keyword.modifier

(typeParameter
  "in" @keyword.modifier)

"throw" @keyword.exception

(moduleExpr
  "module" @variable.builtin)

[
  (outerExpr)
  "super"
  (thisExpr)
] @variable.builtin

[
  "read"
  "read?"
  "read*"
  "trace"
] @function.builtin

(nullLiteralExpr) @constant.builtin

[
  (falseLiteralExpr)
  (trueLiteralExpr)
] @boolean

(newExpr
  (declaredType
    (qualifiedIdentifier
      (identifier) @constructor .)))
