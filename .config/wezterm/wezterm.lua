local wezterm = require("wezterm")

local config = wezterm.config_builder()
config.automatically_reload_config = true

config.initial_cols = 150
config.initial_rows = 40

require("appearance").apply_to_config(config)

config.use_ime = true
config.keys = require("keybinds").keys
config.key_tables = require("keybinds").key_tables

return config
