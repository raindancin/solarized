local M = {}

---@param c SolarizedPalette
function M.get(c)
  return {
    -- menu surface — same treatment as Pmenu/PmenuBorder in editor.lua
    BlinkCmpMenu = { fg = c.fg, bg = c.bg_statusline },
    BlinkCmpMenuBorder = { fg = c.fg_gutter, bg = c.bg_statusline },
    BlinkCmpMenuSelection = { bg = c.bg_highlight, bold = true },

    -- label / match text
    BlinkCmpLabel = { fg = c.fg },
    BlinkCmpLabelDeprecated = { fg = c.fg_gutter, strikethrough = true },
    BlinkCmpLabelMatch = { fg = c.orange, bold = true },
    BlinkCmpLabelDetail = { fg = c.fg_gutter },
    BlinkCmpLabelDescription = { fg = c.fg_gutter, italic = true },

    -- kind icons/text reuse the existing hue budget rather than getting a
    -- unique color per LSP completion-item kind (same mapping as cmp.lua)
    BlinkCmpKind = { fg = c.fg_gutter },
    BlinkCmpKindFunction = { fg = c.blue },
    BlinkCmpKindMethod = { fg = c.blue },
    BlinkCmpKindConstructor = { fg = c.magenta },
    BlinkCmpKindVariable = { fg = c.fg },
    BlinkCmpKindField = { fg = c.magenta },
    BlinkCmpKindProperty = { fg = c.magenta },
    BlinkCmpKindKeyword = { fg = c.gold },
    BlinkCmpKindClass = { fg = c.magenta },
    BlinkCmpKindInterface = { fg = c.magenta },
    BlinkCmpKindStruct = { fg = c.magenta },
    BlinkCmpKindEvent = { fg = c.orange },
    BlinkCmpKindEnum = { fg = c.magenta },
    BlinkCmpKindEnumMember = { fg = c.cyan },
    BlinkCmpKindConstant = { fg = c.cyan },
    BlinkCmpKindText = { fg = c.green },
    BlinkCmpKindSnippet = { fg = c.green },
    BlinkCmpKindColor = { fg = c.green },
    BlinkCmpKindFile = { fg = c.fg },
    BlinkCmpKindFolder = { fg = c.blue },
    BlinkCmpKindModule = { fg = c.orange },
    BlinkCmpKindReference = { fg = c.cyan },
    BlinkCmpKindUnit = { fg = c.cyan },
    BlinkCmpKindValue = { fg = c.cyan },
    BlinkCmpKindOperator = { fg = c.fg },
    BlinkCmpKindTypeParameter = { fg = c.magenta },

    BlinkCmpGhostText = { fg = c.fg_gutter, italic = true },
    BlinkCmpSource = { fg = c.fg_gutter, italic = true },

    -- documentation window — same surface as the menu
    BlinkCmpDoc = { fg = c.fg, bg = c.bg_statusline },
    BlinkCmpDocBorder = { fg = c.fg_gutter, bg = c.bg_statusline },
    BlinkCmpDocSeparator = { fg = c.fg_gutter, bg = c.bg_statusline },

    -- signature help window
    BlinkCmpSignatureHelp = { fg = c.fg, bg = c.bg_statusline },
    BlinkCmpSignatureHelpBorder = { fg = c.fg_gutter, bg = c.bg_statusline },
    BlinkCmpSignatureHelpActiveParameter = { fg = c.orange, bold = true },
  }
end

return M
