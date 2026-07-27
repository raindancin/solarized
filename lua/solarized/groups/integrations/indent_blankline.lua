local M = {}

---@param c SolarizedPalette
function M.get(c)
  return {
    -- indent-blankline.nvim (ibl, v3)
    IblIndent = { fg = c.bg_gutter },
    IblScope = { fg = c.fg_gutter },
    IblWhitespace = { fg = c.bg_gutter },
    -- legacy indent-blankline.nvim (v2) group names, kept for compatibility
    IndentBlanklineChar = { fg = c.bg_gutter },
    IndentBlanklineContextChar = { fg = c.fg_gutter },
    IndentBlanklineContextStart = { sp = c.fg_gutter, underline = true },
  }
end

return M
