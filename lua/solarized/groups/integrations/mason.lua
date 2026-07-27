local M = {}

---@param c SolarizedPalette
function M.get(c)
  return {
    MasonNormal = { fg = c.fg, bg = c.bg },
    MasonHeader = { fg = c.bg, bg = c.blue, bold = true },
    MasonHeaderSecondary = { fg = c.bg, bg = c.magenta, bold = true },
    MasonHighlight = { fg = c.blue },
    MasonHighlightBlock = { fg = c.bg, bg = c.green },
    MasonHighlightBlockBold = { fg = c.bg, bg = c.green, bold = true },
    MasonHighlightSecondary = { fg = c.magenta },
    MasonHighlightBlockSecondary = { fg = c.bg, bg = c.magenta },
    MasonHighlightBlockBoldSecondary = { fg = c.bg, bg = c.magenta, bold = true },
    MasonMuted = { fg = c.fg_gutter },
    MasonMutedBlock = { fg = c.bg, bg = c.fg_gutter },
    MasonError = { fg = c.red },
    MasonWarning = { fg = c.gold },
    MasonHeading = { fg = c.bg, bg = c.fg, bold = true },
  }
end

return M
