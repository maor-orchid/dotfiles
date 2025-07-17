-- Remove silent from ; : mapping, so that : shows up in command mode
vim.keymap.set({ 'n', 'v' }, ';', ':', { silent = false })
vim.keymap.set({ 'n', 'v' }, ':', ';', { silent = false })

-- escape editing mode
vim.keymap.set({ 'i', 't' }, 'jj', '<c-\\><c-n>', { silent = false })
vim.keymap.set('i', '<C-c>', '<c-\\><c-n>', { silent = false })
vim.keymap.set('t', '<C-w><C-w>', '<c-\\><c-n><c-w><c-w>', { silent = false })

-- Keeping the cursor centered.
vim.keymap.set('n', '<C-d>', '<C-d>zz', { desc = 'Scroll downwards' })
vim.keymap.set('n', '<C-u>', '<C-u>zz', { desc = 'Scroll upwards' })
vim.keymap.set('n', 'n', 'nzzzv', { desc = 'Next result' })
vim.keymap.set('n', 'N', 'Nzzzv', { desc = 'Previous result' })

-- remove search highlight
vim.keymap.set('n', '<space>', '<CMD>nohlsearch<CR>', { silent = true })

-- move between buffers
-- vim.keymap.set('n', '<C-l>', '<Cmd>bnext<cr>')
-- vim.keymap.set('n', '<C-j>', '<Cmd>bprev<cr>')
vim.keymap.set('n', 'C', '<Cmd>b#<cr>')

-- David-Kunz/treesitter-unit
vim.keymap.set({ 'x', 'o' }, 'iu', ':lua require"treesitter-unit".select()<CR>')
vim.keymap.set({ 'x', 'o' }, 'au', ':lua require"treesitter-unit".select(true)<CR>')

-- Escape and save changes.
vim.keymap.set({ 's', 'i', 'n', 'v' }, '<C-s>', '<esc>:w<cr>', { desc = 'Exit insert mode and save changes.' })
vim.keymap.set({ 's', 'i', 'n', 'v' }, '<C-S-s>', '<esc>:wa<cr>', { desc = 'Exit insert mode and save all changes.' })

vim.keymap.set({ 'n' }, '<leader>rn', '<cmd>lua vim.lsp.buf.rename()<CR>', { desc = 'Rename symbol' })

vim.keymap.set('n', '<leader>l', function()
  vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end)
