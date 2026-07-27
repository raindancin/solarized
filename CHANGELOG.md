# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.0] - 2026-07-09

### Added

- Initial port to Neovim, using the original Solarized dark palette with a
  semantic-highlighting rule set in place of Solarized's own per-syntax-group
  assignments.
- Base editor highlight groups (`Normal`, `CursorLine`, `Visual`, `StatusLine`, etc).
- Treesitter `@capture` highlighting and legacy `:syntax` group fallback.
- LSP diagnostics, references, and inlay hint highlighting.
- Plugin integrations: telescope.nvim, nvim-cmp, lualine.nvim, leap.nvim,
  mason.nvim, gitsigns.nvim, which-key.nvim, indent-blankline.nvim,
  render-markdown.nvim.
- `extras/kitty/solarized.conf` and `extras/ghostty/solarized`
  terminal theme ports using the same palette.
- `:checkhealth solarized` support.
