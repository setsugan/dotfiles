local wezterm = require("wezterm")
local act = wezterm.action
local docker = require("docker")

return {
  {
    key = "d",
    mods = "CTRL|SHIFT",
    action = wezterm.action_callback(docker.select),
  },

  {
    key = "t",
    mods = "CTRL|SHIFT",
    action = wezterm.action_callback(docker.spawn_tab),
  },

  {
    key = "g",
    mods = "CTRL|SHIFT",
    action = wezterm.action_callback(docker.lazygit),
  },

  {
    key = "w",
    mods = "CTRL|SHIFT",
    action = act.CloseCurrentPane({ confirm = false }),
  },

  {
    key = "Enter",
    mods = "ALT",
    action = wezterm.action_callback(docker.split_horizontal),
  },

  {
    key = "Enter",
    mods = "ALT|SHIFT",
    action = wezterm.action_callback(docker.split_vertical),
  },

  {
    key = "h",
    mods = "ALT",
    action = act.ActivatePaneDirection("Left"),
  },
  {
    key = "j",
    mods = "ALT",
    action = act.ActivatePaneDirection("Down"),
  },
  {
    key = "k",
    mods = "ALT",
    action = act.ActivatePaneDirection("Up"),
  },
  {
    key = "l",
    mods = "ALT",
    action = act.ActivatePaneDirection("Right"),
  },

  {
    key = "LeftArrow",
    mods = "CTRL|SHIFT",
    action = act.AdjustPaneSize({ "Left", 5 }),
  },
  {
    key = "RightArrow",
    mods = "CTRL|SHIFT",
    action = act.AdjustPaneSize({ "Right", 5 }),
  },
  {
    key = "UpArrow",
    mods = "CTRL|SHIFT",
    action = act.AdjustPaneSize({ "Up", 3 }),
  },
  {
    key = "DownArrow",
    mods = "CTRL|SHIFT",
    action = act.AdjustPaneSize({ "Down", 3 }),
  },

  {
    key = "1",
    mods = "ALT",
    action = act.ActivateTab(0),
  },
  {
    key = "2",
    mods = "ALT",
    action = act.ActivateTab(1),
  },
  {
    key = "3",
    mods = "ALT",
    action = act.ActivateTab(2),
  },
  {
    key = "4",
    mods = "ALT",
    action = act.ActivateTab(3),
  },
  {
    key = "5",
    mods = "ALT",
    action = act.ActivateTab(4),
  },
  {
    key = "6",
    mods = "ALT",
    action = act.ActivateTab(5),
  },
  {
    key = "7",
    mods = "ALT",
    action = act.ActivateTab(6),
  },
  {
    key = "8",
    mods = "ALT",
    action = act.ActivateTab(7),
  },
  {
    key = "9",
    mods = "ALT",
    action = act.ActivateTab(8),
  },

  {
    key = "Backspace",
    mods = "CTRL",
    action = wezterm.action.SendString("\x17"),
  },
  {
    key = "phys:Delete",
    mods = "CTRL",
    action = wezterm.action.SendString("\x1bd"),
  },
}
