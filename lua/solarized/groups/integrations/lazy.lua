local M = {}

-- lazy.nvim's own highlight groups (:h lazy.highlights). Several of these
-- default-link to Visual/CursorLine, which in this palette share the exact
-- same bg as NormalFloat -- invisible on top of a floating window that's
-- already that color. Explicit groups here instead, same treatment Mason
-- already gets: a solid accent-colored block for the active state, not a
-- tone-on-tone link.
---@param c SolarizedPalette
function M.get(c)
	return {
		LazyNormal = { fg = c.fg, bg = c.bg_statusline },
		LazyH1 = { fg = c.bg, bg = c.blue, bold = true }, -- "Home (H)" banner, matches MasonHeader
		LazyH2 = { fg = c.gold, bold = true }, -- section titles ("Installed", "Updates")
		LazyButton = { fg = c.fg_gutter, bg = c.bg_gutter }, -- inactive menu buttons
		LazyButtonActive = { fg = c.bg, bg = c.magenta, bold = true }, -- the pink block you asked for
		LazyComment = { fg = c.fg_gutter },
		LazyCommit = { fg = c.cyan },
		LazyCommitIssue = { fg = c.cyan },
		LazyCommitScope = { fg = c.fg_gutter, italic = true },
		LazyCommitType = { fg = c.blue, bold = true },
		LazyDimmed = { fg = c.fg_gutter },
		LazyDir = { fg = c.blue },
		LazyError = { fg = c.red },
		LazyInfo = { fg = c.blue },
		LazyLocal = { fg = c.orange },
		LazyNoCond = { fg = c.gold },
		LazyProgressDone = { fg = c.green },
		LazyProgressTodo = { fg = c.fg_gutter },
		LazyReasonCmd = { fg = c.orange },
		LazyReasonEvent = { fg = c.cyan },
		LazyReasonFt = { fg = c.green },
		LazyReasonImport = { fg = c.blue },
		LazyReasonKeys = { fg = c.gold },
		LazyReasonPlugin = { fg = c.magenta },
		LazyReasonRequire = { fg = c.fg_gutter },
		LazyReasonRuntime = { fg = c.cyan },
		LazyReasonSource = { fg = c.green },
		LazyReasonStart = { fg = c.fg },
		LazySpecial = { fg = c.magenta },
		LazyUrl = { fg = c.cyan, underline = true },
		LazyValue = { fg = c.green },
		LazyWarning = { fg = c.gold },
	}
end

return M
