[
  (path_mod)
  "||"
  "&&"
  "="
  "<"
  ">"
  "<="
  ">="
  "+"
  "-"
  "*"
  "/"
  "!"
  "|"
  "^"
  "!="
] @operator

[
  "_:"
  (namespace)
] @module

"UNDEF" @constant.builtin

"a" @constant.builtin

[
  "ADD"
  "ALL"
  "AS"
  "ASK"
  "BIND"
  "BY"
  "CLEAR"
  "CONSTRUCT"
  "COPY"
  "CREATE"
  "DEFAULT"
  "DELETE"
  "DELETE DATA"
  "DELETE WHERE"
  "DESCRIBE"
  "DROP"
  "FILTER"
  "FROM"
  "GRAPH"
  "GROUP"
  "HAVING"
  "INSERT"
  "INSERT DATA"
  "INTO"
  "LIMIT"
  "LOAD"
  "MINUS"
  "MOVE"
  "NAMED"
  "OFFSET"
  "OPTIONAL"
  "ORDER"
  "PREFIX"
  "SELECT"
  "SERVICE"
  "UNION"
  "USING"
  "VALUES"
  "WHERE"
  "WITH"
  "TO"
] @keyword

[
  "ASC"
  "DESC"
  "DISTINCT"
  "REDUCED"
  "SILENT"
] @keyword.modifier

(string) @string

(echar) @string.escape

(integer) @number

[
  (decimal)
  (double)
] @number.float

(boolean_literal) @boolean

[
  "BASE"
  "PREFIX"
] @keyword

[
  "ABS"
  "AVG"
  "BNODE"
  "BOUND"
  "CEIL"
  "CONCAT"
  "COALESCE"
  "CONTAINS"
  "DATATYPE"
  "DAY"
  "ENCODE_FOR_URI"
  "FLOOR"
  "HOURS"
  "IF"
  "IRI"
  "LANG"
  "LANGMATCHES"
  "LCASE"
  "MD5"
  "MINUTES"
  "MONTH"
  "NOW"
  "RAND"
  "REGEX"
  "ROUND"
  "SECONDS"
  "SHA1"
  "SHA256"
  "SHA384"
  "SHA512"
  "STR"
  "SUM"
  "MAX"
  "MIN"
  "SAMPLE"
  "GROUP_CONCAT"
  "SEPARATOR"
  "COUNT"
  "STRAFTER"
  "STRBEFORE"
  "STRDT"
  "STRENDS"
  "STRLANG"
  "STRLEN"
  "STRSTARTS"
  "STRUUID"
  "TIMEZONE"
  "TZ"
  "UCASE"
  "URI"
  "UUID"
  "YEAR"
  "isBLANK"
  "isIRI"
  "isLITERAL"
  "isNUMERIC"
  "isURI"
  "sameTerm"
  "SUBSTR"
  "REPLACE"
] @function.builtin

[
  "."
  ","
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
  (nil)
  (anon)
] @punctuation.bracket

[
  "EXISTS"
  "IN"
  "NOT"
] @keyword.operator

(comment) @comment @spell

(select_clause
  "*" @character.special)

[
  (var)
  (blank_node_label)
  (prefixed_name)
] @variable

(iri_reference
  [
    "<"
    ">"
  ] @string.special.url) @string.special.url

(lang_tag) @label

(rdf_literal
  "^^" @punctuation.delimiter
  datatype: (_
    [
      "<"
      ">"
      (namespace)
    ] @type) @type)

(function_call
  identifier: (_) @function.call)

(function_call
  identifier: (iri_reference
    [
      "<"
      ">"
    ] @function.call))
