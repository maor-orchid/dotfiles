vim.loader.enable()
-- vim.g.loaded_python_provider = 1
vim.g.python_host_prog = ''
vim.g.python3_host_prog = vim.fn.environ()['HOME'] .. '/.pyenv/shims/python3'

function dump(...) ---@diagnostic disable-line
  local objects = vim.tbl_map(vim.inspect, { ... })
  print(unpack(objects))
end

local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    'git',
    'clone',
    '--filter=blob:none',
    '--single-branch',
    'https://github.com/folke/lazy.nvim.git',
    lazypath,
  })
end
vim.opt.runtimepath:prepend(lazypath)


local plugins = 'lazy_plugins'

require('config.vim_opts')
require('config.keymaps')
require('config.autocmds')
require('lsp')

-- Configure plugins.
require('lazy').setup(plugins, {
  ui = { border = 'rounded' },
  dev = { path = vim.g.projects_dir },
  -- None of my plugins use luarocks so disable this.
  performance = {
    rtp = {
      -- Stuff I don't use.
      disabled_plugins = {
        'gzip',
        'netrwPlugin',
        'rplugin',
        'tarPlugin',
        'tohtml',
        'tutor',
        'zipPlugin',
      },
    },
  },
})
