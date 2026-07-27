-- Lualine theme for solarized.
-- Because this file lives at lua/lualine/themes/solarized.lua, lualine
-- will find it automatically — just set `options.theme = "solarized"`
-- in your lualine config, no extra require() needed.

-- Resolved once, at require-time, against whatever &background currently
-- is. Lualine themes are static tables (no per-redraw callback), so if you
-- flip background at runtime, re-run lualine's setup() to pick up the
-- other palette -- same caveat as any other background-aware colorscheme.
local c = require("solarized.palette").get(vim.o.background)

local theme = {
	normal = {
		a = { fg = c.bg, bg = c.blue, gui = "bold" },
		b = { fg = c.fg, bg = c.bg_statusline },
		c = { fg = c.fg_gutter, bg = c.bg },
	},
	insert = {
		a = { fg = c.bg, bg = c.green_bright, gui = "bold" },
		b = { fg = c.fg, bg = c.bg_statusline },
	},
	visual = {
		a = { fg = c.bg, bg = c.magenta, gui = "bold" },
		b = { fg = c.fg, bg = c.bg_statusline },
	},
	replace = {
		a = { fg = c.bg, bg = c.red, gui = "bold" },
		b = { fg = c.fg, bg = c.bg_statusline },
	},
	command = {
		a = { fg = c.bg, bg = c.gold, gui = "bold" },
		b = { fg = c.fg, bg = c.bg_statusline },
	},
	inactive = {
		a = { fg = c.fg_gutter, bg = c.bg },
		b = { fg = c.fg_gutter, bg = c.bg },
		c = { fg = c.fg_gutter, bg = c.bg },
	},
}

return theme
