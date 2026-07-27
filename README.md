<div align="center">
  <img src="https://user-images.githubusercontent.com/50273941/220346427-b9feee05-490d-442f-bae2-42822fe69ad5.svg" alt="solarized-yinyang" width="350" />
</div>

A Neovim port of [Solarized](https://ethanschoonover.com/solarized/) built
around semantic highlighting instead of Solarized's original per-syntax-group
assignments. All colors are the original Solarized hex values — `base03`
through `base3` plus the eight accents, dark and light — but where they get
used is driven by what a token *means*, not by convention.

The palette is deliberately small: one color per semantic role, reused
consistently across syntax highlighting, diagnostics, and UI elements, so
code stays easy to scan and the visual hierarchy stays predictable.

## Features

- Dark and light variants, same eight accents, same semantic mapping —
  see [Dark / light](#dark--light) below.
- Full [Treesitter](https://neovim.io/doc/user/treesitter.html)
  `@capture` highlighting (Neovim core, no `nvim-treesitter` plugin
  required), with a legacy `:syntax` fallback for filetypes without a
  parser.
- LSP diagnostics, references, inlay hints, and code lens highlighting.
- Plugin integrations for:
  - [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)
  - [oil.nvim](https://github.com/stevearc/oil.nvim)
  - [lazy.nvim](https://github.com/folke/lazy.nvim) (the plugin manager itself)
  - [nvim-cmp](https://github.com/hrsh7th/nvim-cmp)
  - [blink.cmp](https://github.com/saghen/blink.cmp)
  - [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim)
  - [leap.nvim](https://github.com/ggandor/leap.nvim)
  - [mason.nvim](https://github.com/williamboman/mason.nvim)
  - [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim)
  - [which-key.nvim](https://github.com/folke/which-key.nvim)
  - [indent-blankline.nvim](https://github.com/lukas-reineke/indent-blankline.nvim)
  - [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim)
- Matching **kitty** and **ghostty** terminal themes (both dark and light)
  in [`extras/`](./extras), so your terminal and editor use the exact same
  palette.
- `:checkhealth solarized`.

## Requirements

- Neovim >= 0.9
- `vim.o.termguicolors = true`

## Installation

### [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  "raindancin/solarized",
  lazy = false,
  priority = 1000,
  config = function()
    require("solarized").setup({
      -- your config, or omit for defaults
    })
    vim.cmd.colorscheme("solarized")
  end,
}
```

### [packer.nvim](https://github.com/wbthomason/packer.nvim)

```lua
use({
  "raindancin/solarized",
  config = function()
    require("solarized").setup()
    vim.cmd.colorscheme("solarized")
  end,
})
```

### [vim-plug](https://github.com/junegunn/vim-plug)

```vim
Plug 'raindancin/solarized'
```

```lua
require("solarized").setup()
vim.cmd.colorscheme("solarized")
```

`setup()` is optional — `:colorscheme solarized` on its own will use
sensible defaults.

## Configuration

```lua
require("solarized").setup({
  transparent = false,      -- set true to use your terminal's own background
  terminal_colors = true,   -- sync :terminal ANSI colors to this palette
  style = "auto",           -- "auto" | "dark" | "light" -- see Dark / light below

  styles = {
    comments = { italic = true },
    keywords = { italic = false },
    functions = {},
    variables = {},
  },

  integrations = {
    blink = true,
    treesitter = true,
    lsp = true,
    telescope = true,
    cmp = true,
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
})
```

## Lualine

`solarized` ships a theme at:

```
lua/lualine/themes/solarized.lua
```

so lualine finds it automatically:

```lua
require("lualine").setup({
  options = { theme = "solarized" },
})
```

## Dark / light

`style` (default `"auto"`) controls which palette gets used:

- `"auto"` — follows `vim.o.background`. Running `:set background=light`
  (or `=dark`) at any point re-applies the colorscheme with the matching
  palette, same as any other background-aware colorscheme.
- `"dark"` / `"light"` — pins one palette regardless of `&background`.

```lua
require("solarized").setup({ style = "auto" })
vim.o.background = "light" -- or "dark"
vim.cmd.colorscheme("solarized")
```

Both variants use the exact same eight accents at the exact same hex
values — that's the point of Solarized's palette, it was tuned so the
accents hold contrast on either background. Only the neutrals swap, per
the original spec: `base01` <-> `base1` (comments <-> emphasized text) and
`base00` <-> `base0` (secondary <-> default body text). Nothing in
`groups/` changes between variants; only [`lua/solarized/palette.lua`](./lua/solarized/palette.lua)
does.

| Role | Dark | Light |
| ------------------------------ | --------- | --------- |
| Background | `#002b36` (`base03`) | `#fdf6e3` (`base3`) |
| Surfaces / cursorline / gutter | `#073642` (`base02`) | `#eee8d5` (`base2`) |
| Comment / gutter text | `#586e75` (`base01`) | `#93a1a1` (`base1`) |
| Secondary text | `#657b83` (`base00`) | `#839496` (`base0`) |
| Foreground | `#839496` (`base0`) | `#657b83` (`base00`) |
| Bright / emphasized text | `#93a1a1` (`base1`) | `#586e75` (`base01`) |

`extras/kitty/` and `extras/ghostty/` each ship both variants
(`solarized.conf` / `solarized-light.conf`, and `solarized` /
`solarized-light`).

## Semantic highlighting

The same rule applies everywhere in the palette — every highlight group maps
onto exactly one of these roles, and anything not listed inherits from its
parent instead of getting its own color:

| Role | Color |
| ----------------------------- | -------- |
| Language constructs (keywords, control flow, preprocessor) | gold |
| Builtins / booleans | orange |
| Strings | green |
| Documentation | green (dark) |
| Functions / methods | blue |
| Numbers / constants | cyan |
| Types / namespaces | magenta |
| Diagnostics / errors | red |
| Comments | gray |

## Palette reference

Neutrals for both variants are in [Dark / light](#dark--light) above. The
eight accents below are shared by both — same hex, either background:

| Role | Hex |
| ------------------------------ | --------- |
| Language construct — keyword (yellow) | `#b58900` |
| Builtin / boolean (orange) | `#cb4b16` |
| Error / diagnostic (red) | `#dc322f` |
| Type / namespace (magenta) | `#d33682` |
| Info / link (violet) | `#6c71c4` |
| Function (blue) | `#268bd2` |
| Number / constant (cyan) | `#2aa198` |
| String / documentation (green) | `#859900` |

The canonical source for all colors is:

[`lua/solarized/palette.lua`](./lua/solarized/palette.lua)

## License

MIT
