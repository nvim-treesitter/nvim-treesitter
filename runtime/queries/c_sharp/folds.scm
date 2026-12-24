body: [
  (declaration_list)
  (switch_body)
  (enum_member_declaration_list)
] @fold

accessors: (accessor_list) @fold

initializer: (initializer_expression) @fold

[
  (block)
  (preproc_else)
  (using_directive)+
] @fold

[
  (comment)+
  (documentation_comment)+
] @fold
