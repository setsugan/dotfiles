local wezterm = require("wezterm")

local config = wezterm.config_builder()

config.initial_cols = 150
config.initial_rows = 40

config.mux_enable_ssh_agent = false

wezterm.on("window-config-reloaded", function(window)
  local key = "fullscreen_initialized_" .. window:window_id()
  if not wezterm.GLOBAL[key] then
    wezterm.GLOBAL[key] = true
    if not window:get_dimensions().is_full_screen then
      window:toggle_fullscreen()
    end
  end
end)

require("appearance").apply_to_config(config)

config.show_tab_index_in_tab_bar = false
require("tab_title")


config.scrollback_lines = 100000
config.audible_bell = "Disabled"

config.enable_kitty_keyboard = true


config.keys = require("keybindings")
require("hyperlinks").apply_to_config(config)

return config
