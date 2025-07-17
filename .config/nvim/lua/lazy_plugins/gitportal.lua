return {
  'trevorhauter/gitportal.nvim',
  event = 'VeryLazy',
  config = true,
  keys = {
    -- { mode = 'v', '<leader>gg', function() require("gitportal").open_file_in_browser() end,   desc = 'Go to github' },
    -- { mode = 'n', '<leader>gp', function() require("gitportal").open_file_in_browser() end,   desc = 'Go to github' },
    { mode = 'v', '<leader>gl', function() require("gitportal").copy_link_to_clipboard() end, desc = 'Copy github link to clipboard' },
    { mode = 'n', '<leader>gl', function() require("gitportal").copy_link_to_clipboard() end, desc = 'Copy github link to clipboard' },
  }
}
