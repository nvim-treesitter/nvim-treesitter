(list_expression) @indent

(list_expression
  "]" @outdent)

(map_expression) @indent

(map_expression
  "}" @outdent)

(select_expression) @indent

(select_expression
  ")" @outdent)

(select_value) @indent

(select_value
  ")" @outdent)

(select_pattern
  "(" @indent)

(select_pattern
  ")" @outdent)

(select_cases) @indent

(select_cases
  "}" @outdent)

(module) @indent

(module
  ")" @outdent)

(module
  "}" @outdent)
