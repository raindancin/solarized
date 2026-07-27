---@class SolarizedPalette
-- Single source of truth for every color used across the editor, plugin
-- integrations, and the extras/ terminal ports. Built from the original
-- Solarized (solarized.vim) hex values — base03 through base3, plus the
-- eight accent colors.
--
-- Hue budget: everything in this scheme maps onto one of the eight
-- Solarized accents (yellow / orange / red / magenta / violet / blue /
-- cyan / green) plus the Solarized neutrals. Nothing else should be
-- introduced — if a new highlight group is needed, reuse one of these
-- rather than picking a new color.
--
-- Dark and light are the same eight accents at the same hex values —
-- that's the whole point of Solarized's CIELAB-tuned palette, they were
-- designed to hold contrast on both backgrounds. Only the neutrals swap,
-- following the original spec: base01/base1 trade places (comments <->
-- emphasized text) and base00/base0 trade places (secondary <-> default
-- body text), same as solarized.vim does.

local M = {}

M.dark = {
	-- surfaces
	bg = "#002b36",            -- base03
	bg_dark = "#002b36",
	bg_highlight = "#073642",  -- base02 -- cursorline / active line
	bg_gutter = "#073642",     -- gutter, borders, indent guides
	bg_statusline = "#073642", -- statusline, popups, floats
	bg_visual = "#073642",     -- selection
	bg_popup = "#073642",

	-- neutrals
	fg = "#839496",         -- base0  -- default body text
	fg_dark = "#657b83",    -- base00 -- secondary text
	fg_gutter = "#586e75",  -- base01 -- comments, line numbers, muted text
	white = "#93a1a1",      -- base1  -- bright / emphasized text
	none = "NONE",

	-- the eight Solarized accents
	orange = "#cb4b16",      -- builtin / boolean
	green = "#859900",       -- string
	green_dark = "#859900",  -- doc comment (italic carries the distinction)
	green_bright = "#859900", -- hint / diff-add (italic/context carries the distinction)
	blue = "#268bd2",        -- function
	blue_bright = "#6c71c4", -- info (Solarized violet)
	cyan = "#2aa198",        -- numeric constant
	magenta = "#d33682",     -- type / enum / member
	gray = "#586e75",        -- comment (== base01, same as fg_gutter)
	red = "#dc322f",         -- error
	gold = "#b58900",        -- language construct / keyword
	gold_bright = "#b58900", -- tag (same hue as gold)

	-- markdown heading backgrounds: each accent blended into `bg`, used
	-- only by render-markdown.nvim's full-line heading fill
	h1_bg = "#0d4d6d", -- blue
	h2_bg = "#264468", -- blue_bright / violet
	h3_bg = "#3f4c23", -- gold
	h4_bg = "#47362b", -- orange
	h5_bg = "#4d2d34", -- red
	h6_bg = "#4a2f51", -- magenta
}

M.light = {
	-- surfaces
	bg = "#fdf6e3",            -- base3
	bg_dark = "#fdf6e3",
	bg_highlight = "#eee8d5",  -- base2 -- cursorline / active line
	bg_gutter = "#eee8d5",     -- gutter, borders, indent guides
	bg_statusline = "#eee8d5", -- statusline, popups, floats
	bg_visual = "#eee8d5",     -- selection
	bg_popup = "#eee8d5",

	-- neutrals (base01/base1 and base00/base0 swap roles vs. dark)
	fg = "#657b83",         -- base00 -- default body text
	fg_dark = "#839496",    -- base0  -- secondary text
	fg_gutter = "#93a1a1",  -- base1  -- comments, line numbers, muted text
	white = "#586e75",      -- base01 -- bright / emphasized text
	none = "NONE",

	-- the eight Solarized accents -- identical hex to dark, unchanged
	orange = "#cb4b16",
	green = "#859900",
	green_dark = "#859900",
	green_bright = "#859900",
	blue = "#268bd2",
	blue_bright = "#6c71c4",
	cyan = "#2aa198",
	magenta = "#d33682",
	gray = "#93a1a1", -- comment (== base1, same as fg_gutter)
	red = "#dc322f",
	gold = "#b58900",
	gold_bright = "#b58900",

	-- markdown heading backgrounds: same accents blended into the light
	-- `bg` at a lighter ratio (20% vs. dark's 35%) so the fill stays a
	-- paper-like tint instead of a saturated patch
	h1_bg = "#d2e1e0", -- blue
	h2_bg = "#e0dbdd", -- blue_bright / violet
	h3_bg = "#efe0b6", -- gold
	h4_bg = "#f3d4ba", -- orange
	h5_bg = "#f6cfbf", -- red
	h6_bg = "#f5d0d0", -- magenta
}

--- @param style "dark"|"light"
--- @return SolarizedPalette
function M.get(style)
	if style == "light" then
		return M.light
	end
	return M.dark
end

-- Back-compat: M.colors used to be the only table. Keep it pointed at dark
-- so any external code referencing `require("solarized.palette").colors`
-- (e.g. a user's own statusline component) doesn't break.
M.colors = M.dark

return M
