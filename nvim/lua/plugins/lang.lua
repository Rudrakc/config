return {
  -- treesitter: ensure parsers for your languages
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "typescript",
        "tsx",
        "javascript",
        "go",
        "gomod",
        "gowork",
        "gosum",
        "python",
        "json",
        "yaml",
        "html",
        "css",
        "markdown",
        "markdown_inline",
        "bash",
        "lua",
        "regex",
      })
    end,
  },

  -- mason: ensure formatters and linters are installed
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        -- typescript
        "prettier",
        "eslint_d",
        -- go
        "goimports",
        "gofumpt",
        "golines",
        "delve",
        -- python
        "ruff",
        "black",
        "debugpy",
        -- general
        "stylua",
        "shellcheck",
        "shfmt",
      },
    },
  },
}
