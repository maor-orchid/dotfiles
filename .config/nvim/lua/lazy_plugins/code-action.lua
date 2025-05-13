-- return {
--   'aznhe21/actions-preview.nvim',
--   config = function()
--     require('actions-preview').setup({
--       backend = { 'snacks' },
--       snacks = {
--         layout = { preset = 'vertical' },
--       },
--     })
--     vim.keymap.set({ "v", "n" }, "<leader>ca", require("actions-preview").code_actions)
--   end,
-- },
return {
  "rachartier/tiny-code-action.nvim",
  dependencies = {
    { "nvim-lua/plenary.nvim" },
  },
  event = "LspAttach",
  opts = {
    backend = "delta",
    backend_ops = {
      delta = {
        header_lines_to_remove = 4,
        args = {
          "--line-numbers",
        }
      }
    },
    picker = {
      "snacks",
    },
  },
  keys = { { mode = { "v", "n" }, "<leader>ca", function() require("tiny-code-action").code_action() end, desc = "Code actions" },
  },
}
