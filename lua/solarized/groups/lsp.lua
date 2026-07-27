local M = {}

---@param c SolarizedPalette
function M.get(c)
  return {
    DiagnosticError = { fg = c.red },
    DiagnosticWarn = { fg = c.gold },
    DiagnosticInfo = { fg = c.blue_bright },
    DiagnosticHint = { fg = c.green_bright },
    DiagnosticOk = { fg = c.green_bright },

    DiagnosticUnderlineError = { undercurl = true, sp = c.red },
    DiagnosticUnderlineWarn = { undercurl = true, sp = c.gold },
    DiagnosticUnderlineInfo = { undercurl = true, sp = c.blue_bright },
    DiagnosticUnderlineHint = { undercurl = true, sp = c.green_bright },

    DiagnosticVirtualTextError = { fg = c.red, bg = c.none },
    DiagnosticVirtualTextWarn = { fg = c.gold, bg = c.none },
    DiagnosticVirtualTextInfo = { fg = c.blue_bright, bg = c.none },
    DiagnosticVirtualTextHint = { fg = c.green_bright, bg = c.none },

    DiagnosticFloatingError = { fg = c.red },
    DiagnosticFloatingWarn = { fg = c.gold },
    DiagnosticFloatingInfo = { fg = c.blue_bright },
    DiagnosticFloatingHint = { fg = c.green_bright },

    DiagnosticSignError = { fg = c.red },
    DiagnosticSignWarn = { fg = c.gold },
    DiagnosticSignInfo = { fg = c.blue_bright },
    DiagnosticSignHint = { fg = c.green_bright },

    -- word-under-cursor references: intentionally just a background wash,
    -- no new hue introduced
    LspReferenceText = { bg = c.bg_highlight },
    LspReferenceRead = { bg = c.bg_highlight },
    LspReferenceWrite = { bg = c.bg_highlight, underline = true },
    LspReferenceTarget = { bg = c.bg_highlight },

    LspSignatureActiveParameter = { fg = c.orange, bold = true },
    LspCodeLens = { fg = c.fg_gutter, italic = true },
    LspCodeLensSeparator = { fg = c.fg_gutter },
    LspInlayHint = { fg = c.fg_gutter, bg = c.bg_statusline, italic = true },
  }
end

return M
