return {
  { 'neovim/nvim-lspconfig' },
  -- update language servers
  {
    'williamboman/mason.nvim',
    dependencies = 'neovim/nvim-lspconfig',
    build = ':MasonUpdate',
    cmd = { 'Mason', 'MasonInstall', 'MasonUninstall' },
    config = function()
      require('mason').setup()
    end,
  },
  {
    'williamboman/mason-lspconfig.nvim',
    dependencies = 'williamboman/mason.nvim',
  },
  -- ls progress
  {
    'j-hui/fidget.nvim',
    -- tag = 'legacy',
    event = 'LspAttach',
    opts = {
      -- options
    },
  },

  { 'onsails/lspkind-nvim' },

  -- diagnostic lines
  -- {
  --   url = 'https://git.sr.ht/~whynothugo/lsp_lines.nvim',
  --   keys = {
  --     {
  --       '<Leader>l',
  --       function()
  --         require('lsp_lines').toggle()
  --       end,
  --       desc = 'Toggle lsp_lines',
  --     },
  --   },
  --   config = function()
  --     require('lsp_lines').setup()
  --   end,
  --   event = 'VeryLazy',
  -- },
}
