[
  "as"
  "by"
  "extends"
  "from"
  "instanceof"
  "order"
  "select"
  "where"
] @keyword

(predicate) @keyword.function

[
  "newtype"
  "class"
  "module"
] @keyword.type

[
  "and"
  "implies"
  "in"
  "not"
  "or"
  "exists"
  "forall"
  "forex"
] @keyword.operator

(instance_of
  "instanceof" @keyword.operator)

[
  "avg"
  "any"
  "count"
  "concat"
  "max"
  "min"
  "rank"
  "sum"
  "strictconcat"
  "strictcount"
  "strictsum"
  (specialId)
  "unique"
] @function.builtin

"import" @keyword.import

(importDirective
  "as" @keyword.import)

[
  "if"
  "then"
  "else"
] @keyword.conditional

[
  "asc"
  "desc"
] @keyword.modifier

[
  (true)
  (false)
] @boolean

[
  (result)
  (super)
  (this)
] @variable.builtin

[
  "boolean"
  "float"
  "int"
  "date"
  "string"
] @type.builtin

(annotName) @attribute

[
  "<"
  "<="
  "="
  ">"
  ">="
  "-"
  "!="
  "/"
  "*"
  "%"
  "+"
] @operator

[
  "("
  ")"
  "{"
  "}"
  "["
  "]"
] @punctuation.bracket

(module
  [
    "<"
    ">"
  ] @punctuation.bracket)

(moduleInstantiation
  [
    "<"
    ">"
  ] @punctuation.bracket)

[
  ","
  "|"
  "::"
] @punctuation.delimiter

(moduleExpr
  (simpleId) @module)

(module
  name: (moduleName) @module)

(dataclass
  name: (className) @type)

(typeExpr
  name: (className) @type)

(datatype
  name: (className) @type.definition)

(importModuleExpr
  qualName: (simpleId) @module)

(varName) @variable

(integer) @number

(float) @number.float

(string) @string

(aritylessPredicateExpr
  (literalId) @function.call)

(memberPredicate
  name: (predicateName) @function.method)

(qualifiedRhs
  name: (predicateName) @function.method.call)

(classlessPredicate
  name: (predicateName) @function)

(charpred
  (className) @constructor)

[
  (line_comment)
  (block_comment)
] @comment @spell

(qldoc) @comment.documentation
