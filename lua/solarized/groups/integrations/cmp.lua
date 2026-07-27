local M = {}

---@param c SolarizedPalette
function M.get(c)
  return {
    CmpItemAbbr = { fg = c.fg },
    CmpItemAbbrDeprecated = { fg = c.fg_gutter, strikethrough = true },
    CmpItemAbbrMatch = { fg = c.orange, bold = true },
    CmpItemAbbrMatchFuzzy = { fg = c.orange, bold = true },
    CmpItemMenu = { fg = c.fg_gutter, italic = true },

    -- kind icons/text reuse the existing hue budget rather than getting a
    -- unique color per LSP completion-item kind
    CmpItemKind = { fg = c.fg_gutter },
    CmpItemKindFunction = { fg = c.blue },
    CmpItemKindMethod = { fg = c.blue },
    CmpItemKindConstructor = { fg = c.magenta },
    CmpItemKindVariable = { fg = c.fg },
    CmpItemKindField = { fg = c.magenta },
    CmpItemKindProperty = { fg = c.magenta },
    CmpItemKindKeyword = { fg = c.gold },
    CmpItemKindClass = { fg = c.magenta },
    CmpItemKindInterface = { fg = c.magenta },
    CmpItemKindStruct = { fg = c.magenta },
    CmpItemKindEnum = { fg = c.magenta },
    CmpItemKindEnumMember = { fg = c.cyan },
    CmpItemKindConstant = { fg = c.cyan },
    CmpItemKindText = { fg = c.green },
    CmpItemKindSnippet = { fg = c.green },
    CmpItemKindFile = { fg = c.fg },
    CmpItemKindFolder = { fg = c.blue },
    CmpItemKindModule = { fg = c.orange },
    CmpItemKindReference = { fg = c.cyan },
    CmpItemKindUnit = { fg = c.cyan },
    CmpItemKindOperator = { fg = c.fg },
    CmpItemKindTypeParameter = { fg = c.magenta },

    CmpGhostText = { fg = c.fg_gutter, italic = true },
  }
end

return M
