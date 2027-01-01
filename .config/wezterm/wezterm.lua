local wezterm = require("wezterm")

local config = wezterm.config_builder()
config.automatically_reload_config = true

wezterm.on("window-config-reloaded", function(window)
  local key = "initialized_" .. window:window_id()
  if not wezterm.GLOBAL[key] then
    wezterm.GLOBAL[key] = true
    window:maximize()
  end
end)

require("appearance").apply_to_config(config)

config.use_ime = true
config.keys = require("keybinds").keys
config.key_tables = require("keybinds").key_tables

return config
