local M = {}

---@param opts SolarizedConfig?
function M.setup(opts)
	require("solarized.config").setup(opts)
end

--- Resolve which palette table ("dark" or "light") this load should use,
--- and make sure &background agrees with it so other plugins that read
--- vim.o.background (statuslines, other colorschemes' helpers, etc.) see
--- the same answer we do.
---@param style string
---@return "dark"|"light"
local function resolve_background(style)
	if style == "dark" or style == "light" then
		vim.o.background = style
		return style
	end
	-- "auto": trust whatever &background already is.
	return vim.o.background == "light" and "light" or "dark"
end

--- Apply the colorscheme to the current Neovim instance. This is what
--- colors/solarized.lua calls, and what runs on `:colorscheme
--- solarized`.
function M.load()
	if vim.g.colors_name then
		vim.cmd("hi clear")
	end
	if vim.fn.exists("syntax_on") == 1 then
		vim.cmd("syntax reset")
	end

	vim.o.termguicolors = true

	local config = require("solarized.config")
	local background = resolve_background(config.options.style)

	vim.g.colors_name = "solarized"

	local palette = require("solarized.palette").get(background)
	local util = require("solarized.util")
	local groups = require("solarized.groups")

	util.set_highlights(groups.get(palette, config.options))

	if config.options.terminal_colors then
		require("solarized.terminal").setup(palette)
	end

	-- Always clear any previous autocmd here first, whether or not we're
	-- about to re-add one -- otherwise a stale autocmd from a prior "auto"
	-- load would stick around after switching to a forced style, and could
	-- fire off of *our own* `vim.o.background = style` assignment above,
	-- reloading in a loop.
	local augroup = vim.api.nvim_create_augroup("solarized_background", { clear = true })

	-- In "auto" mode, running `:set background=light` (or `=dark`) should
	-- re-apply the colorscheme with the matching palette, same as it would
	-- for any other background-aware colorscheme.
	if config.options.style == "auto" then
		vim.api.nvim_create_autocmd("OptionSet", {
			pattern = "background",
			group = augroup,
			callback = function()
				if vim.g.colors_name == "solarized" then
					M.load()
				end
			end,
		})
	end
end

--- Expose the raw palette for users who want to reference solarized
--- colors in their own config (e.g. a custom statusline component).
---@param style "dark"|"light"|nil defaults to the currently active background
function M.get_palette(style)
	return require("solarized.palette").get(style or vim.o.background)
end

return M
