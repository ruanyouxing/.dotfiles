hl.layer_rule {
  match = {
    namespace = '^(waybar|rofi|kitty|quickshell-bar)$',
  },
  blur = true,
}

hl.window_rule {
  match = {
    class = '^(brave-browser|com.moonlight_stream.Moonlight|zathura)$',
  },
  no_blur = true,
  opaque = true,
}
hl.window_rule {
  match = {
    class = '^(brave-browser)$',
    title = '^(Picture in picture)$',
  },
  float = true,
  size = { 640, 360 },
  move = { 25, 695 },
}

hl.window_rule {
  match = {
    class = '^(mpv)$',
  },
  center = true,
  float = true,
  size = { 960, 540 },
}
hl.window_rule {
  match = {
    class = '^(com.saivert.pwvucontrol)$',
    title = '^(Pipewire Volume Control)$',
  },
  float = true,
  size = { 1000, 420 },
  move = { 900, 60 },
  no_blur = true,
  opaque = true,
}
hl.window_rule {
  match = {
    class = '^(kitty)$',
  },
  fullscreen_state = 0,
}
hl.window_rule {
  match = {
    class = '^(kitty-float)$',
  },
  float = true,
  size = { 1200, 800 },
  center = true,
}

hl.window_rule {
  match = {
    class = '^(flameshot)$',
  },
  fullscreen_state = '3 3',
  move = { 0, 0 },
  pin = true,
}
