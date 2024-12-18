-- debug prints
return {
  'andrewferrier/debugprint.nvim',
  opts = {
    keymaps = {
      normal = {
        plain_below = '<leader>d',
        plain_above = '<leader>D',
        variable_below = '<leader>v',
        variable_above = '<leader>V',
      },
      visual = {
        plain_below = '<leader>d',
        plain_above = '<leader>D',
        variable_below = '<leader>v',
        variable_above = '<leader>V',
      },
    },
    commands = {
      toggle_comment_debug_prints = "ToggleCommentDebugPrints",
      delete_debug_prints = "DeleteDebugPrints",
    },
  },
}
