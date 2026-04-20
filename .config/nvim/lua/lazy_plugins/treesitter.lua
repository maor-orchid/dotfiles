---@diagnostic disable: missing-fields
local function setup()
  -- Install all parsers efficiently
  local all_parsers = {
    'asm',
    'awk',
    'bash',
    'bibtex',
    'c',
    'cmake',
    'cpp',
    'css',
    'csv',
    'diff',
    'dot',
    'git_config',
    'git_rebase',
    'gitcommit',
    'gpg',
    'graphql',
    'html',
    'htmldjango',
    'http',
    'ispc',
    'java',
    'javascript',
    'jinja',
    'jinja_inline',
    'json',
    'latex',
    'lua',
    'make',
    'markdown',
    'markdown_inline',
    'matlab',
    'nginx',
    'passwd',
    'pem',
    'puppet',
    'python',
    'regex',
    'rust',
    'sql',
    'ssh_config',
    'strace',
    'tmux',
    'toml',
    'tsv',
    'vimdoc',
    'xml',
    'yaml',
    'zig',
  }

  require('nvim-treesitter').install(all_parsers)

  -- Optimize autocmd for treesitter activation
  local ts_au = vim.api.nvim_create_augroup('TsAu', { clear = true })
  vim.api.nvim_create_autocmd('FileType', {
    group = ts_au,
    pattern = { '*' },
    callback = function(args)
      local ft = args.match
      -- Cache parser check for performance
      local parsers = require('nvim-treesitter.parsers')
      if parsers[ft] ~= nil then
        require('nvim-treesitter').install({ ft })
        vim.treesitter.start()
      end
    end,
  })
end

return {
  {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate',
    opts = setup,
    branch = 'main',
  },
  {
    'nvim-treesitter/nvim-treesitter-textobjects',
    dependencies = 'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    event = 'VeryLazy',
    opts = {
      select = {
        lookahead = true, -- Automatically jump forward to textobj, similar to targets.vim
      },
    },
    keys = {
      {
        'af',
        function()
          require('nvim-treesitter-textobjects.select').select_textobject('@function.outer', 'textobjects')
        end,
        mode = { 'x', 'o' },
      },
      {
        'if',
        function()
          require('nvim-treesitter-textobjects.select').select_textobject('@function.inner', 'textobjects')
        end,
        mode = { 'x', 'o' },
      },
      {
        'ac',
        function()
          require('nvim-treesitter-textobjects.select').select_textobject('@class.outer', 'textobjects')
        end,
        mode = { 'x', 'o' },
      },
      {
        'ic',
        function()
          require('nvim-treesitter-textobjects.select').select_textobject('@class.inner', 'textobjects')
        end,
        mode = { 'x', 'o' },
      },
    },
  },
  -- {
  --   'windwp/nvim-ts-autotag',
  --   dependencies = 'nvim-treesitter/nvim-treesitter',
  --   config = function()
  --     require('nvim-ts-autotag').setup({
  --       autotag = {
  --         enable = true,
  --       },
  --     })
  --   end,
  --   lazy = true,
  --   event = 'VeryLazy',
  -- },
  {
    'm-demare/hlargs.nvim',
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
    event = 'VeryLazy',
    opts = function()
      require('hlargs').setup({
        disable = function(_, bufnr)
          if vim.b.semantic_tokens then
            return true
          end
          local clients = (vim.lsp.get_clients or vim.lsp.get_active_clients)({ bufnr = bufnr })
          for _, c in pairs(clients) do
            if c.name ~= 'null-ls' and c:supports_method('textDocument/semanticTokens/full') then
              vim.b.semantic_tokens = true
              return vim.b.semantic_tokens
            end
          end
        end,
      })
    end,
  },
  {
    'andymass/vim-matchup',
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
    config = function()
      vim.g.matchup_delim_stopline = 30000
      vim.g.matchup_matchparen_deferred = 5
    end,
  },
  {
    'David-Kunz/treesitter-unit',
    event = 'VeryLazy',
  },

  {
    'hiphish/rainbow-delimiters.nvim',
    event = 'VeryLazy',
  },
  {
    'nvim-treesitter/nvim-treesitter-context',
    event = 'VeryLazy',
  },
}
