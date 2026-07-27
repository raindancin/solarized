local M = {}

---@param c SolarizedPalette
function M.get(c)
  return {
    -- leap's whole UX depends on the labels popping instantly; these are
    -- deliberately the two highest-contrast colors in the palette
    LeapMatch = { fg = c.bg, bg = c.orange, bold = true },
    LeapLabelPrimary = { fg = c.bg, bg = c.red, bold = true },
    LeapLabelSecondary = { fg = c.bg, bg = c.blue, bold = true },
    LeapLabelSelected = { fg = c.bg, bg = c.magenta, bold = true },
    LeapBackdrop = { fg = c.fg_gutter },
  }
end

return M
