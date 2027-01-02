; Literals
(string) @string

(pattern) @string.regexp

[
  (number)
  (bytes)
  (time)
] @number

[
  ; generic
  "yes"
  "no"
  "ask"
  "auto"
  "none"
  "any"
  ; CanonicalizeHostname
  "always"
  ; ControlMaster
  "autoask"
  ; FingerprintHash
  "md5"
  "sha256"
  ; PubkeyAuthentication
  "unbound"
  "host-bound"
  ; RequestTTY
  "force"
  ; SessionType
  "subsystem"
  "default"
  ; StrictHostKeyChecking
  "accept-new"
  "off"
  ; Tunnel
  "point-to-point"
  "ethernet"
  (ipqos)
  (verbosity)
  (facility)
  (authentication)
  (kex)
  (mac)
  (cipher)
  (key_sig)
] @constant.builtin

(uri) @string.special.url

; Keywords
[
  "Host"
  "Match"
] @keyword

(parameter
  keyword: _ @keyword)

"Include" @keyword.import

(parameter
  "Include"
  (pattern) @string.special.path)

(host_declaration
  argument: _ @module)

(match_declaration
  (condition
    criteria: _ @attribute))

"all" @attribute

; Misc
[
  "SSH_AUTH_SOCK"
  (variable)
] @constant

(comment) @comment @spell

; Punctuation
[
  "${"
  "}"
] @punctuation.special

[
  "\""
  ","
  ":"
  "@"
] @punctuation.delimiter

[
  "="
  "!"
  "+"
  "-"
  "^"
] @operator

[
  "*"
  "?"
  (token)
] @character.special
