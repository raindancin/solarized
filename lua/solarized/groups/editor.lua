local M = {}

---@param c SolarizedPalette
function M.get(c)
  return {
    Normal = { fg = c.fg, bg = c.bg },
    NormalNC = { fg = c.fg, bg = c.bg },
    NormalFloat = { fg = c.fg, bg = c.bg_statusline },
    FloatBorder = { fg = c.fg_gutter, bg = c.bg },
    FloatTitle = { fg = c.blue, bg = c.bg_statusline, bold = true },

    Cursor = { fg = c.bg, bg = c.fg },
    lCursor = { fg = c.bg, bg = c.fg },
    CursorLine = { bg = c.bg_highlight },
    CursorLineNr = { fg = c.magenta, bold = true },
    CursorColumn = { bg = c.bg_highlight },

    LineNr = { fg = c.fg_gutter },
    SignColumn = { bg = c.bg },
    FoldColumn = { fg = c.fg_gutter, bg = c.bg },
    Folded = { fg = c.fg_gutter, bg = c.bg_highlight },

    Visual = { bg = c.bg_visual },
    VisualNOS = { bg = c.bg_visual },
    Search = { fg = c.bg, bg = c.gold },
    IncSearch = { fg = c.bg, bg = c.orange },
    CurSearch = { fg = c.bg, bg = c.orange },
    Substitute = { fg = c.bg, bg = c.orange },

    Pmenu = { fg = c.fg, bg = c.bg_statusline },
    PmenuSel = { bg = c.bg_highlight, bold = true },
    PmenuSbar = { bg = c.bg_statusline },
    PmenuThumb = { bg = c.bg_gutter },
    -- Neovim 0.12+ 'pumborder' option: styles the completion popup border,
    -- same treatment as FloatBorder elsewhere.
    PmenuBorder = { fg = c.fg_gutter, bg = c.bg_statusline },
    WildMenu = { fg = c.bg, bg = c.blue },

    StatusLine = { fg = c.fg, bg = c.bg_statusline },
    StatusLineNC = { fg = c.fg_gutter, bg = c.bg_statusline },
    TabLine = { fg = c.fg_gutter, bg = c.bg_statusline },
    TabLineSel = { fg = c.fg, bg = c.bg },
    TabLineFill = { bg = c.bg_statusline },

    VertSplit = { fg = c.fg_gutter },
    WinSeparator = { fg = c.fg_gutter },

    Directory = { fg = c.blue },
    Title = { fg = c.blue, bold = true },
    NonText = { fg = c.bg_gutter },
    SpecialKey = { fg = c.bg_gutter },
    Whitespace = { fg = c.bg_gutter },
    MatchParen = { fg = c.orange, bold = true, underline = true },

    ErrorMsg = { fg = c.red },
    WarningMsg = { fg = c.gold },
    ModeMsg = { fg = c.fg },
    MoreMsg = { fg = c.green },
    Question = { fg = c.blue },

    DiffAdd = { fg = c.green_bright, bg = c.none },
    DiffChange = { fg = c.gold, bg = c.none },
    DiffDelete = { fg = c.red, bg = c.none },
    DiffText = { fg = c.blue, bg = c.none, underline = true },

    ColorColumn = { bg = c.bg_highlight },
    Conceal = { fg = c.fg_gutter },
    QuickFixLine = { bg = c.bg_highlight },
  }
end

return M
