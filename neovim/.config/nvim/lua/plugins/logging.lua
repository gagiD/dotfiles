return {
  "chrisgrieser/nvim-chainsaw",
  dependencies = { "nvim-treesitter/nvim-treesitter" },
  keys = {
    -- Capital 'C' prefix for Chainsaw debugging
    {
      "<leader>Cd",
      function()
        require("chainsaw").variableLog()
      end,
      desc = "Chainsaw Variable Log",
    },
    {
      "<leader>Co",
      function()
        require("chainsaw").objectLog()
      end,
      desc = "Chainsaw Object Log",
    },
    {
      "<leader>Cc",
      function()
        require("chainsaw").clearLog()
      end,
      desc = "Chainsaw Clear Logs",
    },
  },
  opts = {
    logStatements = {
      variableLog = {
        cs = '_logger.LogDebug("🪚 {{marker}} {{var}}: {0}", {{var}});',
        javascript = "console.debug('🪚 {{marker}} {{var}}:', {{var}});",
        typescript = "console.debug('🪚 {{marker}} {{var}}:', {{var}});",
        python = "logging.debug('🪚 {{marker}} {{var}}: %s', {{var}})",
      },
      objectLog = {
        cs = '_logger.LogDebug("🪚 {{marker}} {{var}}: {0}", System.Text.Json.JsonSerializer.Serialize({{var}}));',
        javascript = "console.debug('🪚 {{marker}} {{var}}:', JSON.stringify({{var}}, null, 2));",
        typescript = "console.debug('🪚 {{marker}} {{var}}:', JSON.stringify({{var}}, null, 2));",
        python = "import pprint; logging.debug('🪚 {{marker}} {{var}}:\\n%s', pprint.pformat({{var}}))",
      },
    },
  },
}
