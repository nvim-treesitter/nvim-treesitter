[
  "("
  ")"
] @punctuation.bracket

[
  "="
  ".."
] @operator

[
  ":"
  "->"
] @punctuation.delimiter

(ratio
  ":" @operator)

[
  "#"
  "^"
  "*"
] @punctuation.special

; Entities
[
  "Profile"
  "Extension"
  "ValueSet"
  "CodeSystem"
  "Logical"
  "Resource"
] @keyword.type

"RuleSet" @keyword.function

[
  "Alias"
  "Invariant"
  "Instance"
  "Mapping"
] @keyword

; Metadata Keywords
[
  "Parent"
  "Title"
  "Description"
  "Id"
  "Severity"
  "InstanceOf"
  "Usage"
  "Source"
  "XPath"
  "Target"
  "Expression"
] @property

; Rule Keywords
[
  "contentReference"
  "insert"
  "named"
  "valueset"
  "codes"
  "from"
  "include"
  "exclude"
  "where"
  "system"
  "contains"
  "only"
  "obeys"
  "and"
  "or"
] @keyword

"exactly" @keyword.modifier

; Conditions of a filter, as opposed to lists of items
(vs_filter_list
  [
    "and"
    "or"
  ] @keyword.operator)

; Types
[
  "Reference"
  "Canonical"
] @type.builtin

(sd_metadata
  (parent
    (name))) @type

(target_type
  (name)) @type

; Strings
(string) @string

(multiline_string) @string

; Constants
[
  (strength_value)
  (flag)
] @constant.builtin

(bool) @boolean

; Special Params
(code_value) @variable.parameter

; Extras
(fsh_comment) @comment @spell
