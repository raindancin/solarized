local M = {}

function M.check()
  local health = vim.health or require("health")
  local start = health.start or health.report_start
  local ok = health.ok or health.report_ok
  local warn = health.warn or health.report_warn
  local error_ = health.error or health.report_error
  local info = health.info or health.report_info

  start("solarized")

  if vim.fn.has("nvim-0.9") == 1 then
    ok("Neovim >= 0.9 detected")
  else
    error_("solarized requires Neovim >= 0.9")
  end

  if vim.o.termguicolors then
    ok("termguicolors is enabled")
  else
    warn("termguicolors is not enabled — colors will not render correctly", {
      "Add `vim.o.termguicolors = true` to your config before loading the colorscheme",
    })
  end

  local has_treesitter = pcall(require, "nvim-treesitter")
  if has_treesitter then
    ok("nvim-treesitter detected — full @capture highlighting available")
  else
    info("nvim-treesitter not detected — falling back to legacy :syntax highlighting")
  end

  local config = require("solarized.config")
  info("style: " .. config.options.style .. " (active background: " .. vim.o.background .. ")")

  local enabled = {}
  for name, is_on in pairs(config.options.integrations) do
    if is_on then
      table.insert(enabled, name)
    end
  end
  table.sort(enabled)
  info("Enabled integrations: " .. table.concat(enabled, ", "))
end

return M
