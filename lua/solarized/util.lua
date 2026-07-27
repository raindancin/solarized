local M = {}

--- Apply a table of { GroupName = { fg = ..., bg = ..., ... } | { link = "Other" } }
--- to the running Neovim instance via nvim_set_hl.
---@param groups table<string, table>
function M.set_highlights(groups)
  for group, opts in pairs(groups) do
    vim.api.nvim_set_hl(0, group, opts)
  end
end

--- Shallow-merge any number of highlight-group tables, later tables winning
--- on key conflicts. Used by groups/init.lua to compose the base groups with
--- whichever plugin integrations are enabled.
---@vararg table
---@return table
function M.merge(...)
  local result = {}
  for _, tbl in ipairs({ ... }) do
    for k, v in pairs(tbl) do
      result[k] = v
    end
  end
  return result
end

return M
