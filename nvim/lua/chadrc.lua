---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "catppuccin",
  transparency = true,
  hl_override = {
    NvDashAscii = { fg = "blue" },
  },
}

M.nvdash = {
  load_on_startup = true,
  header = {
    "           ▀ ▀                   ",
    "       █   █▀█     █ █▀█ █ █     ",
    "       █ █ ▀▀█ █▀█ █ ▀█▀ █ █     ",
    "    █▀ █▀▀▀▀▀▀ █▀▀▀▀▀▀▀▀▀▀ ▀     ",
    "  █ ▀▀▀▀ ▀ ▀█ ▀▀ ▀▀▀▀▀▀▀▀▀▀▀▀▀█  ",
    "  █▀█▀█ █▀█ █ █ █▀█ █ █▀█ ▀ ▀ █ █",
    "█ █ ▀▀█ ▀█▀ █ █ ▀▀█ █ ▀▀█ █▀█ █ █",
    "▀▀▀ █ ▀▀▀▀▀▀▀ ▀ ▀▀▀ █ █ █ ▀▀█▀▀ ▀",
    "    ▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀ ▀▀▀▀▀▀▀    ",
    "",
  },
}

return M
