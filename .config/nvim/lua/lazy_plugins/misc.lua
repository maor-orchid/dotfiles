return {
  {
    'folke/tokyonight.nvim',
    lazy = false,
    priority = 1000,
    enabled = true,
    config = function()
      require('tokyonight').setup({
        style = 'night',
        transparent = false,
        opts = {
          cache = true,
          plugins = {
            auto = true,
          }
        }
      })
      vim.cmd('colorscheme tokyonight')
    end,
  },
  -- jump to last place
  { 'farmergreg/vim-lastplace' },
  {
    'tpope/vim-repeat',
    event = 'VeryLazy',
  },
  { 'vim-scripts/dbext.vim',   ft = 'sql', enabled = false },
  {
    'wellle/targets.vim',
    event = 'VeryLazy',
  },

  { 'godlygeek/tabular', cmd = 'Tabularize' },

  -- add cmd utils as vim commands
  {
    'tpope/vim-eunuch',
    cmd = {
      'Delete',
      'Unlink',
      'Remove',
      'Move',
      'Rename',
      'Chmod',
      'Mkdir',
      'Cfind',
      'Lfind',
      'Clocate',
      'Llocate',
      'SudoEdit',
      'SudoWrite',
    }
  },

  -- show mappings
  {
    'folke/which-key.nvim',
    config = true,
    event = 'VeryLazy',
  },

  -- align on character
  {
    'tommcdo/vim-lion',
    keys = {
      { 'gl', nil, desc = 'align right on character', mode = { 'n', 'v' } },
      { 'gL', nil, desc = 'align left on character',  mode = { 'n', 'v' } },
    },
  },

  {
    'ntpeters/vim-better-whitespace',
    event = 'VeryLazy',
  },
  {
    'akinsho/git-conflict.nvim',
    version = '*',
    config = function()
      require('git-conflict').setup({
        default_mappings = false,
      })
    end,
  },
  -- dev icons
  {
    'nvim-tree/nvim-web-devicons',
    config = function()
      -- load devicons
      require('nvim-web-devicons').setup({
        default = true,
        variant = "dark",
      })
    end,
  },
  {
    'smjonas/inc-rename.nvim',
    cmd = 'IncRename',
    keys = {
      {
        'gt',
        function()
          return ':IncRename ' .. vim.fn.expand('<cword>')
        end,
        expr = true,
        desc = 'Incremental rename',
      },
    },
    config = function()
      require('inc_rename').setup()
    end,
  },
  -- live command preview
  {
    'smjonas/live-command.nvim',
    config = function()
      -- live command setup
      require('live-command').setup({
        commands = {
          Norm = { cmd = 'norm' },
        },
      })
    end,
    event = 'VeryLazy',
  },

  -- ts query builder
  -- {
  --   'ziontee113/query-secretary',
  --   keys = {
  --     {
  --       '<leader>qs',
  --       function()
  --         require('query-secretary').query_window_initiate()
  --       end,
  --       noremap = true,
  --       desc = 'query secretary',
  --     },
  --   },
  -- },
  {
    'windwp/nvim-autopairs',
    config = function()
      require('nvim-autopairs').setup({
        disable_filetype = { 'TelescopePrompt' },
        fast_wrap = {
          map = '<M-e>',
          end_key = '$',
        },
      })
    end,
  },
  {
    'tzachar/highlight-undo.nvim',
    opts = {
      ignored_filetypes = { 'neo-tree', 'fugitive', 'TelescopePrompt', 'mason', 'lazy' },
    },
  },
  {
    'tzachar/local-highlight.nvim',
    branch = 'animated',
    config = function()
      require('local-highlight').setup({
        file_types = { 'python', 'cpp', 'lua', 'rust', 'c', 'cpp' },
        animate = {
          enabled = true,
          easing = "linear",
          bg = "FFFF00",
          duration = {
            step = 10,    -- ms per step
            total = 300, -- maximum duration
          },
        },
      })
    end,
  }
}
