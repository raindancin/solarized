local M = {}

---@param c SolarizedPalette
function M.get(c)
  return {
    -- heading levels use the same 6 hues, just cycled — no new colors
    RenderMarkdownH1 = { fg = c.blue, bg = c.h1_bg, bold = true },
    RenderMarkdownH2 = { fg = c.blue_bright, bg = c.h2_bg, bold = true },
    RenderMarkdownH3 = { fg = c.gold, bg = c.h3_bg, bold = true },
    RenderMarkdownH4 = { fg = c.orange, bg = c.h4_bg, bold = true },
    RenderMarkdownH5 = { fg = c.red, bg = c.h5_bg, bold = true },
    RenderMarkdownH6 = { fg = c.magenta, bg = c.h6_bg, bold = true },
    RenderMarkdownH1Bg = { bg = c.h1_bg },
    RenderMarkdownH2Bg = { bg = c.h2_bg },
    RenderMarkdownH3Bg = { bg = c.h3_bg },
    RenderMarkdownH4Bg = { bg = c.h4_bg },
    RenderMarkdownH5Bg = { bg = c.h5_bg },
    RenderMarkdownH6Bg = { bg = c.h6_bg },

    RenderMarkdownCode = { bg = c.bg_statusline },
    RenderMarkdownCodeInline = { fg = c.green, bg = c.bg_statusline },
    RenderMarkdownBullet = { fg = c.orange },
    RenderMarkdownQuote = { fg = c.fg_gutter, italic = true },
    RenderMarkdownLink = { fg = c.blue_bright, underline = true },
    RenderMarkdownDash = { fg = c.fg_gutter },
    RenderMarkdownTableHead = { fg = c.blue, bold = true },
    RenderMarkdownTableRow = { fg = c.fg },
    RenderMarkdownTableFill = { fg = c.bg_gutter },
    RenderMarkdownChecked = { fg = c.green_bright },
    RenderMarkdownUnchecked = { fg = c.fg_gutter },
    RenderMarkdownTodo = { fg = c.gold },
  }
end

return M
