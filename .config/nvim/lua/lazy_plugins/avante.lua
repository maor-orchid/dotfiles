return {
  "yetone/avante.nvim",
  event = "VeryLazy",
  version = false, -- Set this to "*" to always pull the latest release version, or set it to false to update to the latest code changes.
  opts = {
    -- provider = "azure",
    -- azure = {
    --   endpoint = "https://orchid-azure-openai-dev.openai.azure.com",
    --   api_version = "2024-12-01-preview",
    --   deployment = "gpt-4o-2024-05-13",
    --   max_tokens = 16384,
    -- },
    provider = "bedrock",
    bedrock = {
      model = "eu.anthropic.claude-3-7-sonnet-20250219-v1:0",
      timeout = 30000, -- Timeout in milliseconds
      temperature = 0,
      max_tokens = 8000,
    },
  },
  file_selector = {
    provider = 'snacks',
  },
  build = "make",
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "stevearc/dressing.nvim",
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    --- The below dependencies are optional,
    {
      -- Make sure to set this up properly if you have lazy=true
      'MeanderingProgrammer/render-markdown.nvim',
      opts = {
        file_types = { "markdown", "Avante" },
      },
      ft = { "markdown", "Avante" },
    },
  },
  keys = {
    { "<leader>ao", function() require('avante.api').ask({ question = 'Optimize the following code' }) end, desc = "[O]ptimize [C]ode", mode = { 'v' } },
  }
}
