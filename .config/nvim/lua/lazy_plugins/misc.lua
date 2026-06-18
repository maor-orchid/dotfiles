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
          },
        },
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
  {
    'andymass/vim-matchup',
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
    config = function()
      vim.g.matchup_delim_stopline = 30000
      vim.g.matchup_matchparen_deferred = 5
    end,
  },
  { 'vim-scripts/dbext.vim', ft = 'sql', enabled = false },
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
    },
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
      { 'gL', nil, desc = 'align left on character', mode = { 'n', 'v' } },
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
        variant = 'dark',
      })
    end,
  },
  {
    'smjonas/inc-rename.nvim',
    cmd = 'IncRename',
    opts = {
      input_buffer_type = 'snacks',
    },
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
  {
    'ziontee113/query-secretary',
    keys = {
      {
        '<leader>qs',
        function()
          require('query-secretary').query_window_initiate()
        end,
        noremap = true,
        desc = 'query secretary',
      },
    },
  },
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
    -- Load after startup so it never attaches to the startup dashboard buffer
    -- (attaching would flash a full-screen highlight on every dashboard update).
    -- The dashboard is already open/current by VeryLazy, so no BufEnter fires
    -- for it; files opened afterward still attach normally.
    event = 'VeryLazy',
    opts = {
      ignored_filetypes = { 'neo-tree', 'fugitive', 'TelescopePrompt', 'mason', 'lazy', 'snacks_dashboard' },
    },
  },
  {
    'tzachar/local-highlight.nvim',
    opts = {
      file_types = { 'python', 'cpp', 'lua', 'rust', 'c', 'cpp' },
      animate = {
        enabled = true,
        duration = {
          step = 10,
          total = 150,
        },
      },
    },
  },
}
