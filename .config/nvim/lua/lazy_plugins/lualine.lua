return {
  {
    'nvim-lualine/lualine.nvim',
    dependencies = {
      'tzachar/local-highlight.nvim',
      'AndreM222/copilot-lualine',
    },
    config = function()
      local clients_lsp = function()
        local bufnr = vim.api.nvim_get_current_buf()

        local clients = vim.lsp.get_clients()
        if next(clients) == nil then
          return ""
        end

        local c = {}
        for _, client in pairs(clients) do
          table.insert(c, client.name)
        end
        return " " .. table.concat(c, "|")
      end
      require('lualine').setup({
        extensions = { 'trouble',  'lazy', 'mason' },
        options = {
          icons_enabled = true,
          theme = 'tokyonight',
          globalstatus = true,
          component_separators = '|',
          section_separators = { left = '', right = '' },

        },
        sections = {
          lualine_a = {
            { "mode", separator = { left = " ", right = "" }, icon = "" },
          },

          lualine_b = {
            { 'branch' },
            {
              "diff",
              colored = true,
              diff_color = {
                modified = 'LuaLineDiffChange', -- Changes the diff's modified color
                removed  = "LuaLineDiffDelete", -- Changes the diff's removed color
                added    = 'LuaLineDiffAdd',    -- Changes the diff's added color
              },
              -- symbols = { added = " ", modified = " ", removed = " " },
              symbols = { added = ' ', modified = ' ', removed = ' ' },
            },
            { 'diagnostics' }
          },
          lualine_c = {
            {
              "filetype",
              icon_only = true,
              padding = { left = 1, right = 0 },
              separator = { left = "", right = "" },
            },
            {
              'filename',
              padding = { left = 0, right = 0 },
            },
          },
          lualine_x = {
            { clients_lsp },
          },
          lualine_y = {
            {
              function()
                return string.format('refs: %2d', require('local-highlight').match_count())
              end,
            },
          },
          lualine_z = {
            { 'searchcount' },
            { "location", separator = { left = "", right = " " }, icon = "" },
          },
        },
        inactive_sections = {
          lualine_a = { "filename" },
          lualine_b = {},
          lualine_c = {},
          lualine_x = {},
          lualine_y = {},
          lualine_z = { "location" },
        }
      })
      vim.api.nvim_set_hl(0, "LuaLineDiffDelete", { fg = "#F44904", bg = "#3b4261" })
      vim.api.nvim_set_hl(0, "LuaLineDiffChange", { fg = "#FFCC02", bg = "#3b4261" })
      vim.api.nvim_set_hl(0, "LuaLineDiffAdd", { fg = "#5EF3A7", bg = "#3b4261" })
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
