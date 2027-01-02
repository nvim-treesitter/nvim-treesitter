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
((identifier) @type
  (#lua-match? @type "^[A-Z]"))

(clazz
  (identifier) @type)

(typeAlias
  (identifier) @type.definition)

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

(classBody
  (classProperty
    (identifier) @variable.member))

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
  "?" @operator)

[
  "..."
  "...?"
] @punctuation.special

; marks the default type
(defaultUnionType
  "*" @punctuation.special)

[
  (lineComment)
  (blockComment)
] @comment @spell

(docComment) @comment.documentation @spell

(shebangComment) @keyword.directive

; Keywords
"let" @keyword

[
  "for"
  "in"
] @keyword.repeat

"function" @keyword.function

[
  "as"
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
      (identifier) @type .)))
