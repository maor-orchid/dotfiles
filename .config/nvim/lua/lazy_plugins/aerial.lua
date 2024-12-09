return {
  'stevearc/aerial.nvim',
  opts = {},
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "nvim-tree/nvim-web-devicons"
  },
  event = 'VeryLazy',
  keys = {
    {
      '<c-f>', '<cmd>AerialToggle<cr>', mode = 'n'
    }
  }
}
