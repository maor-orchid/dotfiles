return {
  {
    'nvim-lualine/lualine.nvim',
    dependencies = {
      'tzachar/local-highlight.nvim',
      'AndreM222/copilot-lualine',
    },
    config = function()
      local trouble = require("trouble")
      local symbols = trouble.statusline({
        mode = "lsp_document_symbols",
        groups = {},
        title = false,
        filter = { range = true },
        format = "{kind_icon}{symbol.name:Normal}",
        -- The following line is needed to fix the background color
        -- Set it to the lualine section you want to use
        hl_group = "lualine_c_normal",
      })
      require('lualine').setup({
        extensions = { 'trouble', 'fugitive', 'lazy', 'mason' },
        options = {
          icons_enabled = true,
          theme = 'tokyonight',
          globalstatus = true,
          component_separators = '|',
          section_separators = { left = '', right = '' },
        },
        sections = {
          lualine_a = {
            { 'mode', separator = { left = '' }, right_padding = 2 },
          },
          lualine_x = {
            { symbols.get, cond = symbols.has },
            { 'copilot',   show_colors = true },
            'encoding',
            'fileformat',
            'filetype',
          },
          lualine_y = {
            {
              'progress',
              function()
                return string.format('match count: %2d', require('local-highlight').match_count())
              end,
            }
          },
          lualine_z = {
            'searchcount',
            { 'location', separator = { right = '' }, left_padding = 2 },
          },
        },
      })
    end,
  },
  {
    'tzachar/local-highlight.nvim',
    config = function()
      require('local-highlight').setup({
        file_types = { 'python', 'cpp', 'lua', 'rust', 'c', 'cpp' },
      })
    end,
  }
}
