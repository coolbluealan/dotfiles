return {
  "stevearc/conform.nvim",
  config = function()
    local conform = require("conform")
    local function web_formatters(bufnr)
      if require("personal.biome").available(bufnr) then
        return { "biome-check" }
      end
      return { "prettier", "eslint_d" }
    end
    conform.formatters.lean4 = {
      command = "lake",
      args = { "env", "lean", "--fmt", "$FILENAME" },
      stdin = false,
    }
    conform.formatters.shfmt = {
      prepend_args = { "--indent", 2, "--case-indent", "--simplify" },
    }
    conform.formatters.sqlfluff = {
      exit_codes = { 0, 1 },
    }

    conform.setup({
      formatters_by_ft = {
        c = { "clang-format" },
        cpp = { "clang-format" },
        cs = { "clang-format" },
        css = { "prettier" },
        fish = { "fish_indent" },
        haskell = { "ormolu" },
        html = { "prettier" },
        htmldjango = { "djlint" },
        javascript = web_formatters,
        json = { "prettier" },
        lean = { "lean4" },
        lua = { "stylua" },
        markdown = { "rumdl" },
        python = { "ruff_fix", "ruff_format" },
        rust = { "rustfmt" },
        scss = { "prettier" },
        sh = { "shfmt" },
        sql = { "sqlfluff" },
        tex = { "latexindent" },
        typescript = web_formatters,
        typescriptreact = web_formatters,
        yaml = { "prettier" },
        ["*"] = { "trim_newlines", "trim_whitespace" },
      },

      format_on_save = {
        lsp_format = "fallback",
        timeout_ms = 1000,
      },
    })
  end,
}
