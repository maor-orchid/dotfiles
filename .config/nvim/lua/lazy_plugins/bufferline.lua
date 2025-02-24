return {
  {
    'akinsho/bufferline.nvim',
    event = 'VeryLazy',
    opts = {
      options = {
        separator_style = "slant",
        show_buffer_close_icons = true,
        buffer_close_icon = '󰅖',
        truncate_names = false,
        indicator = { style = 'underline' },
        offsets = {
          {
            filetype = "snacks_layout_box",
            text = '󰙅  File Explorer',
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
    },
  },
}
