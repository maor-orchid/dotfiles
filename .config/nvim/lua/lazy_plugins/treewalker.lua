return {
  "aaronik/treewalker.nvim",
  opts = {
    highlight = true -- default is false
  },
  keys = {
    { '<C-j>', '<cmd>Treewalker Down<CR>',  desc = 'Move next block' },
    { '<C-k>', '<cmd>Treewalker Up<CR>',    desc = 'Move previous block' },
  }
}
