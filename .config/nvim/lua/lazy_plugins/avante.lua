return {
  'yetone/avante.nvim',
  event = 'VeryLazy',
  version = false, -- Set this to "*" to always pull the latest release version, or set it to false to update to the latest code changes.
  opts = {
    provider = 'copilot',
    -- mode = "legacy",
    -- disabled_tools = { "python" },
    providers = {
      copilot = {
        -- model = 'gpt-4.1',
        model = 'claude-sonnet-4',
        extra_body_requests = {
          temperature = 0,
          -- max_tokens = 128000,
          -- disable_tools = true,
        },
      },
      azure = {
        endpoint = 'https://orchid-azure-openai-dev.openai.azure.com',
        api_version = '2024-12-01-preview',
        deployment = 'gpt-4o-2024-05-13',
        extra_body_requests = {
          temperature = 0,
          max_tokens = 16384,
        },
        -- disable_tools = true,
      },
      bedrock = {
        model = 'eu.anthropic.claude-3-7-sonnet-20250219-v1:0',
        extra_body_requests = {
          temperature = 0,
          max_tokens = 17000,
        },
        -- disable_tools = true,
      },
    },
    behaviour = {
      enable_token_counting = false,
    },
    file_selector = {
      provider = 'snacks',
    },
    input = {
      provider = 'snacks',
      provider_opts = {
        -- Additional snacks.input options
        title = 'Avante Input',
        icon = ' ',
      },
    },
  },
  build = 'make',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'MunifTanjim/nui.nvim',
    'stevearc/dressing.nvim',
    'zbirenbaum/copilot.lua',
    {
      -- Make sure to set this up properly if you have lazy=true
      'MeanderingProgrammer/render-markdown.nvim',
      opts = {
        file_types = { 'markdown', 'Avante' },
      },
      ft = { 'markdown', 'Avante' },
    },
  },
  keys = {
    {
      '<leader>ao',
      function()
        require('avante.api').ask({ question = 'Optimize the following code' })
      end,
      desc = '[O]ptimize [C]ode',
      mode = { 'v' },
    },
  },
}
