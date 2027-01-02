; highlights.scm
[
  "|["
  "]"
  "("
  ")"
  "|("
  ")|"
] @punctuation.bracket

[
  ","
  ";"
  ":"
  "|"
] @punctuation.delimiter

[
  "EXTERNAL"
  "out of"
] @keyword

(number) @number

(identifier) @variable

(version) @string.special

(anonymous_block) @string

(limit) @property

(time) @string.special

(limit
  (identifier) @property)

(event_detail
  (event_detail_value) @string)

(log_level_setting
  (component) @property)

(log_level_setting
  (log_level) @constant)

(log_entry
  (event_identifier
    (identifier) @type))
