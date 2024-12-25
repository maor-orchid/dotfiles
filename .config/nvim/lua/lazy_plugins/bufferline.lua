return {
  {
    'akinsho/bufferline.nvim',
    event = 'VeryLazy',
    opts = {
      options = {
        separator_style = "slant",
        show_close_icon = true,
        show_buffer_close_icons = true,
        truncate_names = false,
        indicator = { style = 'underline' },
        offsets = {
          {
            filetype = "neo-tree",
            text = "File Explorer",
            highlight = "Directory",
            separator = true -- use a "true" to enable the default, or set your own character
          }
        },
        diagnostics = 'nvim_lsp',
        diagnostics_indicator = function(count, level, diagnostics_dict, context)
          local icon = level:match("error") and " " or " "
          return " " .. icon .. count
        end
      },
    },
    keys = {
      -- Buffer navigation.
      { '<S-TAB>',    '<cmd>BufferLineCyclePrev<cr>',   desc = 'Previous buffer' },
      { '<TAB>',      '<cmd>BufferLineCycleNext<cr>',   desc = 'Next buffer' },
      -- { '<leader>bp', '<cmd>BufferLinePick<cr>',        desc = 'Pick a buffer to open' },
      -- { '<leader>bc', '<cmd>BufferLinePickClose<cr>',   desc = 'Select a buffer to close' },
      -- { '<leader>bl', '<cmd>BufferLineCloseLeft<cr>',   desc = 'Close buffers to the left' },
      -- { '<leader>br', '<cmd>BufferLineCloseRight<cr>',  desc = 'Close buffers to the right' },
      -- { '<leader>bo', '<cmd>BufferLineCloseOthers<cr>', desc = 'Close other buffers' },
    },
  },
}
