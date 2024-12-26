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
      vim.api.nvim_set_hl(0, "LuaLineDiffDelete", { fg = "#E06C75" })
      vim.api.nvim_set_hl(0, "LuaLineDiffChange", { fg = "#E5C07B" })
      vim.api.nvim_set_hl(0, "LuaLineDiffAdd", { fg = "#98C379" })
      require('lualine').setup({
        extensions = { 'trouble' },
        options = {
          icons_enabled = true,
          theme = 'tokyonight',
          globalstatus = true,
          component_separators = '',
          section_separators = { left = '', right = '' },

        },
        sections = {
          lualine_a = {
            -- { 'mode', separator = { left = '' }, right_padding = 2 },

            { "mode", separator = { left = " ", right = "" }, icon = "" },
          },
          lualine_b = {
            {
              "filetype",
              icon_only = true,
              padding = { left = 1, right = 0 },
            },
            "filename",
          },
          lualine_c = {
            { "branch", icon = "" },
            {
              "diff",
              colored = true,
              diff_color = {
                added    = 'LuaLineDiffAdd',    -- Changes',    -- Changes the diff's added color
                modified = 'LuaLineDiffChange', -- Changes the diff's modified color
                removed  = 'LuaLineDiffDelete', -- Changes the diff's removed color
              },
              -- symbols = { added = " ", modified = " ", removed = " " },
              symbols = { added = '+', modified = '~', removed = '-' },
            },
          },
          lualine_x = {
            {
              "diagnostics",
              symbols = { error = " ", warn = " ", info = " ", hint = "" },
              updatge_in_insert = true,
            },
            -- { symbols.get, cond = symbols.has },
          },
          lualine_y = {
            { clients_lsp },
            {
              function()
                return string.format('refs: %2d', require('local-highlight').match_count())
              end,
            }
          },
          lualine_z = {
            'searchcount',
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
