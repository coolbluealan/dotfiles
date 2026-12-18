return {
  "mfussenegger/nvim-lint",
  config = function()
    local lint = require("lint")
    lint.linters.biomejs.cmd = function()
      local root = vim.fs.root(0, { "biome.json", "biome.jsonc", ".biome.json", ".biome.jsonc" })
      local binary = root and root .. "/node_modules/.bin/biome"
      return binary and vim.fn.executable(binary) == 1 and binary or "biome"
    end

    vim.api.nvim_create_autocmd("BufWritePost", {
      callback = function()
        local ft = vim.bo.filetype
        if (ft == "javascript" or ft == "typescript" or ft == "typescriptreact")
          and require("personal.biome").available(0)
        then
          lint.try_lint("biomejs")
        else
          lint.try_lint()
        end
        lint.try_lint("codespell")
      end,
    })

    lint.linters_by_ft = {
      javascript = { "eslint_d" },
      rust = { "clippy" },
      sql = { "sqlfluff" },
      tex = { "chktex" },
      typescript = { "eslint_d" },
      typescriptreact = { "eslint_d" },
    }
  end,
}
