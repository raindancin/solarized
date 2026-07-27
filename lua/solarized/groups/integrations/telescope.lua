local M = {}

---@param c SolarizedPalette
function M.get(c)
  return {
        TelescopeBorder = { fg = c.fg_gutter, bg = c.bg },
		TelescopeNormal = { fg = c.fg, bg = c.bg },
		TelescopePromptBorder = { fg = c.fg_gutter, bg = c.bg },
		TelescopeTitle = { fg = c.bg, bg = c.orange },
		TelescopePromptTitle = { fg = c.bg, bg = c.orange, bold = true },
		TelescopeMatching = { fg = c.orange }
	}
end

return M
