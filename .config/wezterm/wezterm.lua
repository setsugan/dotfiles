local wezterm = require 'wezterm'

local config = wezterm.config_builder()
config.automatically_reload_config = true

config.initial_cols = 150
config.initial_rows = 40
config.font = wezterm.font 'Moralerspace Neon JPDOC'
config.font_size = 12.0
config.line_height = 1.1
config.color_scheme = "Humanoid dark (base16)"
config.use_ime = true
-- config.window_background_opacity = 0.85
-- config.window_decorations = "RESIZE"

config.window_padding = {
  left = 8,
  right = 12,
  top = 4,
  bottom = 0,
}


config.keys = require("keybinds").keys
config.key_tables = require("keybinds").key_tables

return config
