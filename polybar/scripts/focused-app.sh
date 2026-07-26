#!/usr/bin/env bash
# Prints the application name (WM_CLASS) of the focused i3 window,
# not its dynamic title, updating live via i3 IPC events.

i3-msg -t get_tree | jq -r '
  .. | select(.type? and .focused? == true) | .window_properties.class // .name // "Desktop"
' | head -1

i3-msg -t subscribe -m '["window"]' | jq -r --unbuffered '
  select(.change == "focus") |
  .container.window_properties.class // .container.name // "Desktop"
'
