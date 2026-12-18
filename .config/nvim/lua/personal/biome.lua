local M = {}

function M.available(bufnr)
  local root = vim.fs.root(bufnr, { "biome.json", "biome.jsonc", ".biome.json", ".biome.jsonc" })
  if not root then
    return false
  end
  return vim.fn.executable(root .. "/node_modules/.bin/biome") == 1 or vim.fn.executable("biome") == 1
end

return M
