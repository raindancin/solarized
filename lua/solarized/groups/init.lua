local util = require("solarized.util")

local M = {}

--- Build the full highlight-group table for the given palette + options.
---@param c SolarizedPalette
---@param opts SolarizedConfig
---@return table
function M.get(c, opts)
  local groups = util.merge(
    require("solarized.groups.editor").get(c),
    require("solarized.groups.syntax").get(c, opts.styles)
  )

  local integrations = opts.integrations

  if integrations.lsp then
    groups = util.merge(groups, require("solarized.groups.lsp").get(c))
  end
  if integrations.telescope then
    groups = util.merge(groups, require("solarized.groups.integrations.telescope").get(c))
  end
  if integrations.cmp then
    groups = util.merge(groups, require("solarized.groups.integrations.cmp").get(c))
  end
  if integrations.blink then
    groups = util.merge(groups, require("solarized.groups.integrations.blink").get(c))
  end
  if integrations.leap then
    groups = util.merge(groups, require("solarized.groups.integrations.leap").get(c))
  end
  if integrations.mason then
    groups = util.merge(groups, require("solarized.groups.integrations.mason").get(c))
  end
  if integrations.gitsigns then
    groups = util.merge(groups, require("solarized.groups.integrations.gitsigns").get(c))
  end
  if integrations.which_key then
    groups = util.merge(groups, require("solarized.groups.integrations.which_key").get(c))
  end
  if integrations.indent_blankline then
    groups = util.merge(groups, require("solarized.groups.integrations.indent_blankline").get(c))
  end
  if integrations.render_markdown then
    groups = util.merge(groups, require("solarized.groups.integrations.render_markdown").get(c))
  end
  if integrations.oil then
    groups = util.merge(groups, require("solarized.groups.integrations.oil").get(c))
  end
  if integrations.oil then
    groups = util.merge(groups, require("solarized.groups.integrations.oil").get(c))
  end
  if integrations.lazy then
    groups = util.merge(groups, require("solarized.groups.integrations.lazy").get(c))
  end

  if opts.transparent then
    groups.Normal = vim.tbl_extend("force", groups.Normal, { bg = c.none })
    groups.NormalNC = vim.tbl_extend("force", groups.NormalNC, { bg = c.none })
    groups.SignColumn = vim.tbl_extend("force", groups.SignColumn, { bg = c.none })
    groups.LineNr = vim.tbl_extend("force", groups.LineNr, { bg = c.none })
    groups.FoldColumn = vim.tbl_extend("force", groups.FoldColumn, { bg = c.none })
  end

  return groups
end

return M
