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
  'rachartier/tiny-code-action.nvim',
  dependencies = {
    { 'nvim-lua/plenary.nvim' },
  },
  event = 'LspAttach',
  opts = {
    backend = 'delta',
    backend_ops = {
      delta = {
        header_lines_to_remove = 4,
        args = {
          '--line-numbers',
        },
      },
    },
    picker = {
      'snacks',
      opts = {
        layout = {
          -- this is the same as "vertical", but flipped
          layout = {
            backdrop = false,
            width = 0.5,
            min_width = 80,
            height = 0.8,
            min_height = 30,
            box = 'vertical',
            border = 'rounded',
            title = '{title} {live} {flags}',
            title_pos = 'center',
            { win = 'preview', title = '{preview}', height = 0.4, border = 'top' },
            { win = 'input', height = 1, border = 'bottom' },
            { win = 'list', border = 'none' },
          },
        },
      },
    },
  },
  keys = { {
    mode = { 'v', 'n' },
    '<leader>ca',
    function()
      require('tiny-code-action').code_action()
    end,
    desc = 'Code actions',
  } },
}
