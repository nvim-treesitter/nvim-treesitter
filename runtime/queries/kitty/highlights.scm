(line_continuation) @punctuation.special

(comment
  (comment_content) @spell) @comment

[
  (pixel)
  (percentage)
  (number)
  "pt"
  "px"
  "%"
  "ratio"
  "c"
  (time_suffix)
] @number

[
  "steps"
  "cubic-bezier"
] @function.call

(boolean) @boolean

(color) @number

; named colors
(color
  _ @constant)

(string) @string

[
  (ctrl)
  (alt)
  (shift)
  (function)
  (super)
  (mouse_button)
  (up)
  (left)
  (right)
  (middle)
  (down)
] @constant.builtin

[
  "+"
  ">"
  ":"
  "-"
  (separator)
  "="
  ","
  "'"
] @punctuation.delimiter

[
  "("
  ")"
] @punctuation.bracket

(special) @variable.builtin

(key) @character

(path) @string.special.path

(label) @label

(constant) @constant

(direction) @constant

(pattern) @string.regexp

(flag) @variable.parameter

((string) @variable.parameter
  (#lua-match? @variable.parameter "^-"))

(generic_action) @function.call

(action_name) @function.call

(font_feature) @type

[
  (signal_name)
  (clear_target)
  (ligature_target)
  (window_location)
  (stdin_source)
  (marker_type)
  (window_state)
  (logo_position)
  (mouse_selection_type)
  (window_layout)
  (os_window)
  "ignore-shell"
  (detach_into)
  "@selection"
  (kitty_shell_open_as)
  (mouse_event)
  (font_modification_type)
  (ease_step_position)
  (filter_element_type)
  "all"
  (ligature_disabled)
  (clipboard_action)
  (shell_feature)
  (source_strategy)
  (notification_time)
  (paste_action)
  (pointer)
  (layout)
  (launch_type_value)
  (os_window_class)
  (layout_type)
  (cursor)
  (spacing_type)
  (remote_action)
] @constant.builtin

(kitten
  target: (string) @function.call)

[
  (color_option_name)
  "map"
  "mouse_map"
  (option_name)
] @keyword

(open_url
  value: (string) @string.special.url)

(handle_click_actions
  _ @constant.builtin)

(title) @string.special

(font_change_amount
  sign: (font_change_sign) @operator)

(aliased_action
  name: (string) @function.call)

(set_colors
  "set_colors" @function.call)

(include
  (option_name) @keyword.import)

(include
  environment_variable: (string) @variable.builtin)

(key_focus_on
  condition: (string) @string.special)

(mouse_mode
  [
    "grabbed"
    "ungrabbed"
  ] @constant.builtin)

(font_property
  name: (string) @property)

(url_excluded_characters
  value: (string) @character)

(transparent_color
  "@" @punctuation.special
  (alpha) @number)

(env
  variable: (string) @variable.builtin)

(boolean_operator) @keyword.operator

(notification_action) @function.call
