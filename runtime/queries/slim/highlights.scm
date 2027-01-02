(comment) @comment @spell

(tag_id) @constant

(tag_class) @type

(injector) @keyword.import

(directive_sign) @keyword.directive

[
  (string_start)
  (string_content)
  (string_end)
] @string

(bracket) @punctuation.bracket

[
  "#{"
  "}"
] @punctuation.special

(delimiter) @operator

(parameter_name) @tag.attribute

(text_inline) @spell

(text_block) @markup.raw.block

; Markup tags
; https://developer.mozilla.org/en-US/docs/Web/HTML/Element
(tag_name) @tag

((tag_name) @tag.builtin
  (#any-of? @tag.builtin
    "html" "head" "title" "base" "link" "meta" "style" "body" "article" "section" "nav" "aside" "h1"
    "h2" "h3" "h4" "h5" "h6" "hgroup" "header" "footer" "address" "p" "hr" "pre" "blockquote" "ol"
    "ul" "menu" "li" "dl" "dt" "dd" "figure" "figcaption" "main" "div" "a" "em" "strong" "small" "s"
    "cite" "q" "dfn" "abbr" "rt" "rp" "data" "time" "code" "var" "samp" "kbd" "sub" "sup" "i" "b"
    "u" "mark" "bdi" "bdo" "span" "br" "wbr" "ins" "del" "picture" "source" "img" "iframe" "embed"
    "object" "param" "video" "audio" "track" "map" "area" "table" "caption" "colgroup" "col" "tbody"
    "thead" "tfoot" "tr" "td" "th" "form" "label" "input" "button" "select" "datalist" "optgroup"
    "option" "textarea" "output" "progress" "meter" "fieldset" "legend" "details" "summary" "dialog"
    "script" "noscript" "template" "slot" "canvas"))

((tag_name) @keyword.directive
  (#eq? @keyword.directive "doctype"))
