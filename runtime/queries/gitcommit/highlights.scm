(comment) @comment

(generated_comment) @comment

(title) @markup.heading

(branch) @markup.link

(change) @keyword

(filepath) @string.special.path

(arrow) @punctuation.delimiter

(subject) @markup.heading @spell

(subject
  (subject_prefix) @keyword @nospell)

(prefix
  (type) @keyword @nospell)

(prefix
  (scope) @variable.parameter @nospell)

(prefix
  [
    "("
    ")"
  ] @punctuation.bracket)

(prefix
  ":" @punctuation.delimiter)

(prefix
  "!" @punctuation.special)

(message) @spell

(trailer
  (token) @label)

(breaking_change
  (token) @comment.error)

(breaking_change
  (value) @spell)

(scissor) @keyword.directive
