local M = {}

---@class SolarizedConfig
M.defaults = {
  -- Make the background transparent (useful for terminal background images
  -- or when you already set a background color at the terminal-emulator
  -- level, e.g. via extras/kitty or extras/ghostty).
  transparent = false,

  -- Set vim.g.terminal_color_0..15 from the same palette used by the editor,
  -- so :terminal buffers match the rest of the UI.
  terminal_colors = true,

  -- "auto"  -- follow vim.o.background, and re-apply automatically if you
  --            change it at runtime with :set background=light|dark.
  -- "dark"  -- always use the dark palette, regardless of &background.
  -- "light" -- always use the light palette, regardless of &background.
  style = "auto",

  styles = {
    comments = { italic = true },
    keywords = { italic = false },
    functions = {},
    variables = {},
  },

  -- Each integration can be toggled off if you don't use the plugin, to
  -- avoid setting highlight groups that will never be read.
  integrations = {
    treesitter = true,
    lsp = true,
    telescope = true,
    cmp = true,
    blink = true,
    lualine = true,
    leap = true,
    mason = true,
    gitsigns = true,
    which_key = true,
    indent_blankline = true,
    render_markdown = true,
    oil = true,
    lazy = true,
  },
}

M.options = vim.deepcopy(M.defaults)

---@param opts SolarizedConfig?
function M.setup(opts)
  M.options = vim.tbl_deep_extend("force", {}, M.defaults, opts or {})
end

return M
