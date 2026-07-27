local M = {}

---@param c SolarizedPalette
function M.get(c)
  return {
    WhichKey = { fg = c.blue },
    WhichKeyGroup = { fg = c.orange },
    WhichKeyDesc = { fg = c.fg },
    WhichKeySeparator = { fg = c.fg_gutter },
    WhichKeyNormal = { bg = c.bg },
    WhichKeyBorder = { fg = c.fg_gutter, bg = c.bg },
    WhichKeyValue = { fg = c.fg_gutter },
    WhichKeyIcon = { fg = c.magenta },
    WhichKeyIconGreen = { fg = c.green_bright },
    WhichKeyIconRed = { fg = c.red },
    WhichKeyIconOrange = { fg = c.orange },
    WhichKeyIconYellow = { fg = c.gold },
    WhichKeyIconBlue = { fg = c.blue },
    WhichKeyIconPurple = { fg = c.magenta },
  }
end

return M
