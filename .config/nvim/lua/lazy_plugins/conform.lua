vim.api.nvim_set_option_value('formatexpr', "v:lua.require'conform'.formatexpr(#{timeout_ms:3000})", { buf = bufnr })

return {
  'stevearc/conform.nvim',
  keys = {
    {
      -- Customize or remove this keymap to your liking
      '<leader>F',
      function()
        require('conform').format({ async = true, lsp_fallback = true })
      end,
      mode = '',
      desc = 'Format buffer',
    },
  },
  opts = {
    formatters = {
      ruff = {
        prepend_args = { '--line-length', 130 },
      },
      sql_formatter = {
        prepend_args = { '--max-line-length', 130 },
      },
    },
    formatters_by_ft = {
      json = { 'fixjson' },
      jsonl = { 'jq' },
      python = { 'ruff_format', 'ruff_fix', 'ruff_organize_imports' },
      bash = { 'beautysh' },
      yaml = { 'yamlfmt' },
      sql = { 'sql_formatter' },
      lua = { 'stylua' },
      toml = { 'taplo' },
      sh = { 'beautysh' },
    },
  },
}
