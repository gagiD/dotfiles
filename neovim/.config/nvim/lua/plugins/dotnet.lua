return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        roslyn_ls = {
          cmd = { "roslyn-language-server", "--stdio", "--logLevel=Error" },
          flags = {
            debounce_text_changes = 250,
          },
          settings = {
            ["csharp|background_analysis"] = {
              dotnet_analyzer_diagnostics_scope = "openFiles",
              dotnet_compiler_diagnostics_scope = "openFiles",
            },
            ["csharp|code_lens"] = {
              dotnet_enable_references_code_lens = false,
            },
          },
        },
      },
      setup = {
        roslyn_ls = function(_, opts)
          Snacks.util.lsp.on({ name = "roslyn_ls" }, function(buffer, client)
            -- Kill semantic tokens safely inside the modern callback context
            client.server_capabilities.semanticTokensProvider = nil
          end)
        end,
      },
    },
  },
}
