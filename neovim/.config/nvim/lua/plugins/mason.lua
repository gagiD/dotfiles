return {
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "stylua",
        "shfmt",
        "bash-language-server",
        "css-lsp",
        "gopls",
        "helm-ls",
        "html-lsp",
        "marksman",
        "phpactor",
        -- formatting
        "prettier",
        "oxfmt",
        "oxlint",
        -- code spell
        -- "cspell",
      },
    },
  },
}
