vim.lsp.on_type_formatting.enable()
return {
  { 'neovim/nvim-lspconfig' },
  {
    'mason-org/mason.nvim',
    dependencies = 'neovim/nvim-lspconfig',
    build = ':MasonUpdate',
    cmd = { 'Mason', 'MasonInstall', 'MasonUninstall' },
    config = true,
  },
  {
    'mason-org/mason-lspconfig.nvim',
    dependencies = { 'mason-org/mason.nvim', 'neovim/nvim-lspconfig' },
    event = 'VeryLazy',
    config = true,
  },
}
