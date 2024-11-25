local vim = vim


-- Debug prints
vim.keymap.set("n", "<Leader>d", function() return require('debugprint').debugprint() end,
  { expr = true, desc = "Debug line below" })
vim.keymap.set("n", "<Leader>D", function() return require('debugprint').debugprint({ above = true }) end,
  { expr = true, desc = 'Debug line above' })
vim.keymap.set('n', '<leader>v', function() return require("debugprint").debugprint({ variable = true }) end,
  { expr = true, desc = 'Variable debug line below' })
vim.keymap.set('n', '<leader>V',
  function() return require("debugprint").debugprint({ above = true, variable = true }) end,
  { expr = true, desc = 'Variable debug line above' })

-- Remove silent from ; : mapping, so that : shows up in command mode
vim.keymap.set({ 'n', 'v' }, ';', ':', { silent = false })
vim.keymap.set({ 'n', 'v' }, ':', ';', { silent = false })

-- escape editing mode
vim.keymap.set({ 'i', 't' }, 'jj', '<c-\\><c-n>', { silent = false })
vim.keymap.set('i', '<C-c>', '<c-\\><c-n>', { silent = false })
vim.keymap.set('t', '<C-w><C-w>', '<c-\\><c-n><c-w><c-w>', { silent = false })

-- when moving to next search, center and open folds
vim.keymap.set('n', 'n', 'nzzzv', { noremap = true, silent = true })
-- remove search highlight
vim.keymap.set('n', '<space>', '<CMD>nohlsearch<CR>', { silent = true })


-- move between buffers
vim.keymap.set('n', '<C-l>', '<Cmd>bnext<cr>')
vim.keymap.set('n', '<C-j>', '<Cmd>bprev<cr>')
vim.keymap.set('n', '<C-k>', '<Cmd>b#<cr>')

-- David-Kunz/treesitter-unit
vim.keymap.set({ 'x', 'o' }, 'iu', ':lua require"treesitter-unit".select()<CR>')
vim.keymap.set({ 'x', 'o' }, 'au', ':lua require"treesitter-unit".select(true)<CR>')

-- undo
-- vim.keymap.set('n', '<F5>', '<Cmd>MundoToggle<cr>')


-- buf_set_keymap('n', 'gr', '<cmd>lua require("telescope.builtin").lsp_references()<CR>', opts)
-- DAP
-- <F12>
vim.keymap.set('n', '<F5>', function() require('dap').continue() end, { desc = 'DAP Continue' })
vim.keymap.set('n', '<F14>', function() require('dap').step_over() end, { desc = 'DAP Step Over' })
vim.keymap.set('n', '<F13>', function() require('dap').step_into() end, { desc = 'DAP Step Into' })
vim.keymap.set('n', '<F15>', function() require('dap').step_out() end, { desc = 'DAP Step Out' })
vim.keymap.set('n', '<Leader>b', function() require('dap').toggle_breakpoint() end, { desc = 'DAP Toggle Breakpoint' })
vim.keymap.set('n', '<Leader>B', function() require('dap').set_breakpoint() end, { desc = 'DAP Set Breakpoint' })
vim.keymap.set('n', '<Leader>lp', function() require('dap').set_breakpoint(nil, nil, vim.fn.input('Log point message: ')) end, { desc = 'DAP Set Log Point' })
vim.keymap.set('n', '<Leader>dr', function() require('dap').repl.open() end, { desc = 'DAP Open REPL' })
vim.keymap.set('n', '<Leader>dl', function() require('dap').run_last() end, { desc = 'DAP Run Last' })
vim.keymap.set({ 'n', 'v' }, '<Leader>dh', function() require('dap.ui.widgets').hover() end, { desc = 'DAP Hover' })
vim.keymap.set({ 'n', 'v' }, '<Leader>dp', function() require('dap.ui.widgets').preview() end, { desc = 'DAP Preview' })
vim.keymap.set('n', '<Leader>df', function()
  local widgets = require('dap.ui.widgets')
  widgets.centered_float(widgets.frames)
end, { desc = 'DAP Frames' })
vim.keymap.set('n', '<Leader>ds', function()
  local widgets = require('dap.ui.widgets')
  widgets.centered_float(widgets.scopes)
end, { desc = 'DAP Scopes' })
