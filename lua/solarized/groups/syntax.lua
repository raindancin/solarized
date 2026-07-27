local M = {}

---@param c SolarizedPalette
---@param styles table
function M.get(c, styles)
  return {
    -- legacy :syntax groups (used as link targets and as the fallback for
    -- filetypes with no treesitter parser)
    Comment = vim.tbl_extend("force", { fg = c.gray }, styles.comments),

    Constant = { fg = c.cyan },
    String = { fg = c.green },
    Character = { fg = c.green },
    Number = { fg = c.cyan },
    Boolean = { fg = c.orange },
    Float = { fg = c.cyan },

    Identifier = { fg = c.fg },
    Function = vim.tbl_extend("force", { fg = c.blue }, styles.functions),

    Statement = vim.tbl_extend("force", { fg = c.gold }, styles.keywords),
    Conditional = vim.tbl_extend("force", { fg = c.gold }, styles.keywords),
    Repeat = vim.tbl_extend("force", { fg = c.gold }, styles.keywords),
    Label = { fg = c.gold },
    Operator = { link = "Identifier" },
    Keyword = vim.tbl_extend("force", { fg = c.gold }, styles.keywords),
    Exception = vim.tbl_extend("force", { fg = c.gold }, styles.keywords),

    PreProc = { fg = c.gold },
    Include = { fg = c.gold },
    Define = { fg = c.gold },
    Macro = { fg = c.gold },
    PreCondit = { fg = c.gold },

    Type = { fg = c.magenta },
    StorageClass = { fg = c.gold },
    Structure = { fg = c.magenta },
    Typedef = { fg = c.magenta },

    Special = { link = "Identifier" },
    SpecialChar = { fg = c.green },
    Tag = { fg = c.gold_bright },
    Delimiter = { link = "Identifier" },
    SpecialComment = { fg = c.gray, italic = true },
    Debug = { fg = c.red },

    Underlined = { underline = true },
    Ignore = { fg = c.fg_gutter },
    Error = { fg = c.red },
    Todo = { fg = c.bg, bg = c.gold, bold = true },

    -- Treesitter captures. Only captures that need to be visually distinct
    -- from their parent get an explicit color; everything else links back
    -- to the legacy group above so the hue budget stays fixed regardless of
    -- how granular a given parser's captures are.
    ["@comment"] = { link = "Comment" },
    ["@comment.documentation"] = { fg = c.green_dark, italic = true },
    ["@comment.error"] = { fg = c.red },
    ["@comment.warning"] = { fg = c.gold },
    ["@comment.todo"] = { link = "Todo" },

    ["@string"] = { link = "String" },
    ["@string.documentation"] = { fg = c.green },
    ["@string.escape"] = { fg = c.orange },
    ["@string.regexp"] = { fg = c.orange },
    ["@string.special"] = { fg = c.green },
    ["@character"] = { link = "Character" },
    ["@character.special"] = { fg = c.orange },

    ["@number"] = { link = "Number" },
    ["@number.float"] = { link = "Number" },
    ["@boolean"] = { link = "Boolean" },
    ["@float"] = { link = "Number" },

    ["@function"] = { link = "Function" },
    ["@function.builtin"] = { fg = c.blue, italic = true },
    ["@function.call"] = { link = "Function" },
    ["@function.macro"] = { link = "Function" },
    ["@function.method"] = { link = "Function" },
    ["@function.method.call"] = { link = "Function" },
    ["@constructor"] = { fg = c.magenta },

    ["@variable"] = { link = "Identifier" },
    ["@variable.builtin"] = { fg = c.orange, italic = true },
    ["@variable.parameter"] = { link = "Identifier" },
    ["@variable.parameter.builtin"] = { fg = c.orange, italic = true },
    ["@variable.member"] = { fg = c.magenta },

    ["@keyword"] = { link = "Keyword" },
    ["@keyword.coroutine"] = { link = "Keyword" },
    ["@keyword.function"] = { link = "Keyword" },
    ["@keyword.operator"] = { link = "Keyword" },
    ["@keyword.import"] = { link = "Keyword" },
    ["@keyword.repeat"] = { link = "Keyword" },
    ["@keyword.return"] = { link = "Keyword" },
    ["@keyword.debug"] = { fg = c.red },
    ["@keyword.exception"] = { link = "Keyword" },
    ["@keyword.conditional"] = { link = "Keyword" },
    ["@keyword.directive"] = { link = "Keyword" },
    ["@conditional"] = { link = "Keyword" },
    ["@repeat"] = { link = "Keyword" },
    ["@exception"] = { link = "Keyword" },

    ["@operator"] = { link = "Identifier" },
    ["@punctuation.delimiter"] = { link = "Identifier" },
    ["@punctuation.bracket"] = { link = "Identifier" },
    ["@punctuation.special"] = { fg = c.orange },

    ["@type"] = { link = "Type" },
    ["@type.builtin"] = { fg = c.orange },
    ["@type.definition"] = { link = "Type" },
    ["@attribute"] = { fg = c.magenta },
    ["@attribute.builtin"] = { fg = c.magenta },
    ["@property"] = { link = "Identifier" },
    ["@field"] = { fg = c.magenta },
    ["@parameter"] = { link = "Identifier" },

    ["@constant"] = { link = "Constant" },
    ["@constant.builtin"] = { fg = c.orange },
    ["@constant.macro"] = { fg = c.orange },

    ["@module"] = { link = "Identifier" },
    ["@namespace"] = { link = "Identifier" },
    ["@symbol"] = { fg = c.green },
    ["@label"] = { link = "Label" },

    ["@tag"] = { link = "Tag" },
    ["@tag.attribute"] = { fg = c.orange },
    ["@tag.delimiter"] = { fg = c.fg_gutter },

    ["@markup.heading"] = { fg = c.magenta, bold = true },
    ["@markup.heading.1"] = { fg = c.blue, bold = true },
    ["@markup.heading.2"] = { fg = c.blue_bright, bold = true },
    ["@markup.heading.3"] = { fg = c.gold, bold = true },
    ["@markup.heading.4"] = { fg = c.orange, bold = true },
    ["@markup.heading.5"] = { fg = c.red, bold = true },
    ["@markup.heading.6"] = { fg = c.magenta, bold = true },
    ["@markup.strong"] = { bold = true },
    ["@markup.italic"] = { italic = true },
    ["@markup.strikethrough"] = { strikethrough = true },
    ["@markup.underline"] = { underline = true },
    ["@markup.link"] = { fg = c.blue_bright },
    ["@markup.link.label"] = { fg = c.blue_bright },
    ["@markup.link.url"] = { fg = c.blue_bright, underline = true },
    ["@markup.raw"] = { fg = c.green, bg = c.bg_statusline },
    ["@markup.list"] = { fg = c.gold },
    ["@markup.list.checked"] = { fg = c.green_bright },
    ["@markup.list.unchecked"] = { fg = c.fg_gutter },
    ["@markup.quote"] = { fg = c.fg_gutter, italic = true },

    ["@diff.plus"] = { fg = c.green_bright },
    ["@diff.minus"] = { fg = c.red },
    ["@diff.delta"] = { fg = c.blue },
  }
end

return M
