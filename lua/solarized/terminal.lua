local M = {}

--- Set vim.g.terminal_color_0..15 so that Neovim's built-in :terminal uses
--- the exact same 16-color mapping as extras/kitty and extras/ghostty.
---@param c SolarizedPalette
function M.setup(c)
  vim.g.terminal_color_0 = c.bg
  vim.g.terminal_color_8 = c.fg_gutter

  vim.g.terminal_color_1 = c.red
  vim.g.terminal_color_9 = c.orange

  vim.g.terminal_color_2 = c.green
  vim.g.terminal_color_10 = c.green_bright

  vim.g.terminal_color_3 = c.gold
  vim.g.terminal_color_11 = c.gold_bright

  vim.g.terminal_color_4 = c.blue
  vim.g.terminal_color_12 = c.blue_bright

  vim.g.terminal_color_5 = c.magenta
  vim.g.terminal_color_13 = c.magenta

  vim.g.terminal_color_6 = c.cyan
  vim.g.terminal_color_14 = c.cyan

  vim.g.terminal_color_7 = c.fg
  vim.g.terminal_color_15 = c.white

  vim.g.terminal_color_background = c.bg
  vim.g.terminal_color_foreground = c.fg
end

return M
