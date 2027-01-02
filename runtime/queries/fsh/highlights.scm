[
  "("
  ")"
] @punctuation.bracket

[
  "^"
  "="
] @operator

[
  ":"
  "->"
] @punctuation.delimiter

(ratio
  ":" @operator)

[
  "#"
  ".."
  "*"
] @punctuation.special

; Entities
[
  "Profile"
  "Alias"
  "Extension"
  "Invariant"
  "Instance"
  "ValueSet"
  "CodeSystem"
  "Mapping"
  "Logical"
  "Resource"
  "RuleSet"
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
] @keyword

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
  "exactly"
] @keyword

[
  "and"
  "or"
  "contains"
  "only"
  "obeys"
] @keyword.operator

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
(strength_value) @constant

(bool) @boolean

(flag) @constant

; Special Params
(code_value) @variable.parameter

; Extras
(fsh_comment) @comment @spell
