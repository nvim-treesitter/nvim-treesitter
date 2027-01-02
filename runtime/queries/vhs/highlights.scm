[
  "Output"
  "Backspace"
  "Down"
  "Enter"
  "Escape"
  "Left"
  "Right"
  "Space"
  "Tab"
  "Up"
  "Set"
  "Type"
  "Sleep"
  "Hide"
  "Show"
  "Copy"
  "Env"
  "PageDown"
  "PageUp"
  "Paste"
  "Require"
  "Wait"
  "Line"
  "Screen"
] @keyword

"Source" @keyword.import

[
  "Shell"
  "FontFamily"
  "FontSize"
  "Framerate"
  "PlaybackSpeed"
  "Height"
  "LetterSpacing"
  "TypingSpeed"
  "LineHeight"
  "Padding"
  "Theme"
  "LoopOffset"
  "Width"
  "BorderRadius"
  "Margin"
  "MarginFill"
  "WindowBar"
  "WindowBarSize"
  "CursorBlink"
] @property

[
  "@"
  "+"
] @operator

[
  (control)
  (alt)
  (shift)
] @function.macro

(regex) @string.regexp

(float) @number.float

(integer) @number

(comment) @comment @spell

[
  (string)
  (json)
] @string

(path) @string.special.path

(time) @string.special
