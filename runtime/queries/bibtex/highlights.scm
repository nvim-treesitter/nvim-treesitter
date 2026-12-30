; CREDITS @pfoerster (adapted from https://github.com/latex-lsp/tree-sitter-bibtex)
[
  (string_type)
  (preamble_type)
  (entry_type)
] @keyword

[
  (junk)
  (comment)
  (line_comment)
] @comment

[
  (comment)
  (line_comment)
] @spell

[
  "="
  "#"
] @operator

(command) @function.builtin

(number) @number

(field
  name: (identifier) @property)

; The name of a string, as in `month = jan`
(token
  (identifier) @constant)

[
  (brace_word)
  (quote_word)
] @string

; The names of fields are case-insensitive
((field
  name: (identifier) @_url
  value: (value
    (token
      [
        (brace_word)
        (quote_word)
      ] @string.special.url)))
  (#any-of? @_url "url" "Url" "URL" "doi" "Doi" "DOI"))

[
  (key_brace)
  (key_paren)
] @markup.link.label

(string
  name: (identifier) @constant)

[
  "{"
  "}"
  "("
  ")"
] @punctuation.bracket

"," @punctuation.delimiter
