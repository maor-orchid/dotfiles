return {
  "rachartier/tiny-code-action.nvim",
  dependencies = {
    { "nvim-lua/plenary.nvim" },
    { "nvim-telescope/telescope.nvim" },
  },
  event = "LspAttach",
  config = true,
  keys = {
    { "<leader>ca", '<cmd>lua require("tiny-code-action").code_action()<cr>', desc = 'show code actions' },
  }

}
