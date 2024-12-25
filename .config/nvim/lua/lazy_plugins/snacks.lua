return {
  "folke/snacks.nvim",
  dependencies = {
    'echasnovski/mini.icons'
  },
  priority = 1000,
  lazy = false,
  config = function()
    vim.api.nvim_set_hl(0, "RainbowRed", { fg = "#E06C75" })
    vim.api.nvim_set_hl(0, "RainbowYellow", { fg = "#E5C07B" })
    vim.api.nvim_set_hl(0, "RainbowBlue", { fg = "#61AFEF" })
    vim.api.nvim_set_hl(0, "RainbowOrange", { fg = "#D19A66" })
    vim.api.nvim_set_hl(0, "RainbowGreen", { fg = "#98C379" })
    vim.api.nvim_set_hl(0, "RainbowViolet", { fg = "#C678DD" })
    vim.api.nvim_set_hl(0, "RainbowCyan", { fg = "#56B6C2" })
    require('snacks').setup({
      bigfile = {
        enabled = true,
        notify = true,            -- show notification when big file detected
        size = 1.5 * 1024 * 1024, -- 1.5MB
        -- Enable or disable features when big file detected
        ---@param ctx {buf: number, ft:string}
        setup = function(ctx)
          vim.cmd([[NoMatchParen]])
          Snacks.util.wo(0, { foldmethod = "manual", statuscolumn = "", conceallevel = 0 }) ---@diagnostic disable-line
          vim.b.minianimate_disable = true
          vim.schedule(function()
            vim.bo[ctx.buf].syntax = ctx.ft
          end)
        end,
      },
      scroll = { enabled = true },
      indent = {
        enabled = true,
        scope = {
          char = '┃',
          hl = {
            "RainbowRed",
            "RainbowYellow",
            "RainbowBlue",
            "RainbowOrange",
            "RainbowGreen",
            "RainbowViolet",
            "RainbowCyan",
          },
        },
        animate = {
          duration = {
            step = 10,
            total = 10,
          },
        },
      },
      animate = { enabled = true },
      bufdelete = { enabled = true },
      debug = { enabled = false },
      git = { enabled = false },
      gitbrowse = { enabled = false },
      lazygit = { enabled = true },
      notify = { enabled = true },
      notifier = {
        enabled = true,
        timeout = 3000,
      },
      quickfile = { enabled = false },
      rename = { enabled = false },
      statuscolumn = {
        enabled = true,
        left = { "mark", "sign" },
        right = { "fold", "git" },
        folds = {
          open = false,
          git_hl = false,
        },
        git = { patterns = { 'GitSigns' } },
      },
      terminal = { enabled = false },
      toggle = { enabled = false },
      win = { enabled = true },
      words = { enabled = true },
      styles = {
        notification = {
          wo = { wrap = true } -- Wrap notifications
        }
      }
    })
  end,
  keys = {
    { "<leader>gg", function() Snacks.lazygit() end, desc = "Lazygit" },
    { "<leader>bd", function() Snacks.bufdelete() end,        desc = "Delete Buffer" },
  },
}
