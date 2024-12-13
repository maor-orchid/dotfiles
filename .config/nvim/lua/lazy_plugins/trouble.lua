return {
  'folke/trouble.nvim',
  cmd = "Trouble",
  keys = {
    { "<leader>xX", "<cmd>Trouble diagnostics toggle<cr>",              desc = "Diagnostics (Trouble)", },
    { "<leader>xx", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer Diagnostics (Trouble)", },
    { "<leader>xq", "<cmd>Trouble qflist toggle<cr>",                   desc = "Quickfix List (Trouble)" },
    { "<leader>ff", "<cmd>Trouble symbols toggle<cr>",                  desc = "Show functions in file" },
  },
  opts = {}, -- for default options, refer to the configuration section for custom setup.
}
