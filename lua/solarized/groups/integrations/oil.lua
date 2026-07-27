local M = {}

-- oil.nvim highlight groups. Several of these default-link to Directory/
-- Comment already, which the editor groups set correctly on their own --
-- these overrides exist so Oil gets the same deliberate, semantic treatment
-- as everything else instead of leaning on link defaults. Check
-- `:h oil-highlights` against your installed version if any of these names
-- have moved.
---@param c SolarizedPalette
function M.get(c)
	return {
		OilDir = { fg = c.blue, bold = true },
		OilDirIcon = { fg = c.blue },
		OilFile = { fg = c.fg },
		OilHidden = { fg = c.fg_gutter },
		OilDirHidden = { fg = c.fg_gutter },
		OilLink = { fg = c.cyan },
		OilLinkTarget = { fg = c.fg_gutter, italic = true },
		OilSocket = { fg = c.magenta },
		OilCreate = { fg = c.green_bright },
		OilDelete = { fg = c.red },
		OilMove = { fg = c.gold },
		OilCopy = { fg = c.green_bright },
		OilChange = { fg = c.orange },
	}
end

return M
