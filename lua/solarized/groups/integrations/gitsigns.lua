local M = {}

---@param c SolarizedPalette
function M.get(c)
  return {
    -- reuses string-green / warning-gold / error-red rather than a
    -- dedicated diff palette, per the hue budget
    GitSignsAdd = { fg = c.green_bright },
    GitSignsChange = { fg = c.gold },
    GitSignsDelete = { fg = c.red },
    GitSignsAddLn = { fg = c.green_bright, bg = c.bg_highlight },
    GitSignsChangeLn = { fg = c.gold, bg = c.bg_highlight },
    GitSignsDeleteLn = { fg = c.red, bg = c.bg_highlight },
    GitSignsAddPreview = { fg = c.green_bright, bg = c.bg_highlight },
    GitSignsDeletePreview = { fg = c.red, bg = c.bg_highlight },
    GitSignsCurrentLineBlame = { fg = c.fg_gutter, italic = true },
    GitSignsAddNr = { fg = c.green_bright },
    GitSignsChangeNr = { fg = c.gold },
    GitSignsDeleteNr = { fg = c.red },
  }
end

return M
