return {
  'aznhe21/actions-preview.nvim',
  config = function()
    require('actions-preview').setup({
      backend = { 'snacks' },
      snacks = {
        layout = { preset = 'vertical' },
      },
    })
    vim.keymap.set({ "v", "n" }, "<leader>ca", require("actions-preview").code_actions)
  end,
}
