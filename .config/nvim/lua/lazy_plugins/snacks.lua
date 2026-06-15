return {
  'folke/snacks.nvim',
  dependencies = {
    'nvim-tree/nvim-web-devicons',
  },
  priority = 1000,
  lazy = false,
  config = function()
    vim.api.nvim_set_hl(0, 'RainbowRed', { fg = '#E06C75' })
    vim.api.nvim_set_hl(0, 'RainbowYellow', { fg = '#E5C07B' })
    vim.api.nvim_set_hl(0, 'RainbowBlue', { fg = '#61AFEF' })
    vim.api.nvim_set_hl(0, 'RainbowOrange', { fg = '#D19A66' })
    vim.api.nvim_set_hl(0, 'RainbowGreen', { fg = '#98C379' })
    vim.api.nvim_set_hl(0, 'RainbowViolet', { fg = '#C678DD' })
    vim.api.nvim_set_hl(0, 'RainbowCyan', { fg = '#56B6C2' })
    -- Settle re-render: ~1.5s after the dashboard opens, fast git/gh commands have
    -- finished and cached. A single update() then re-renders everything from the
    -- (clean, no-process) cache, replacing any [Process exited 0] from live runs.
    vim.api.nvim_create_autocmd('User', {
      pattern = 'SnacksDashboardOpened',
      group   = vim.api.nvim_create_augroup('snacks_dashboard_settle', { clear = true }),
      callback = function()
        vim.defer_fn(function() pcall(Snacks.dashboard.update) end, 1500)
      end,
    })

    require('snacks').setup({
      explorer = {
        replace_netrw = false,
      },
      dashboard = require('config.snacks_dashboard'),
      bigfile = {
        enabled = true,
        notify = true, -- show notification when big file detected
        size = 1.5 * 1024 * 1024, -- 1.5MB
        -- Enable or disable features when big file detected
        ---@param ctx {buf: number, ft:string}
        setup = function(ctx)
          vim.cmd([[NoMatchParen]])
          Snacks.util.wo(0, { foldmethod = 'manual', statuscolumn = '', conceallevel = 0 }) ---@diagnostic disable-line
          vim.b.minianimate_disable = true
          vim.schedule(function()
            vim.bo[ctx.buf].syntax = ctx.ft
          end)
        end,
      },
      scroll = {
        enable = true,
        animate = {
          duration = { step = 15, total = 250 },
          easing = 'linear',
        },
        spamming = 10, -- threshold for spamming detection
        -- what buffers to animate
        filter = function(buf)
          return vim.g.snacks_scroll ~= false and vim.b[buf].snacks_scroll ~= false and vim.bo[buf].buftype ~= 'terminal'
        end,
      },
      indent = {
        enabled = true,
        scope = {
          char = '┃',
          hl = {
            'RainbowRed',
            'RainbowYellow',
            'RainbowBlue',
            'RainbowOrange',
            'RainbowGreen',
            'RainbowViolet',
            'RainbowCyan',
          },
        },
        animate = {
          duration = {
            step = 10,
            total = 200,
          },
        },
      },
      picker = {
        ui_select = true,
        layout = {
          -- The default layout for "telescopy" pickers, e.g. `files`, `commands`, ...
          -- It will not override non-standard pickers, e.g. `explorer`, `lines`, ...
          preset = function()
            return vim.o.columns >= 120 and 'telescope' or 'vertical'
          end,
        },
        layouts = {
          telescope = {
            reverse = false,
            layout = {
              box = 'horizontal',
              backdrop = false,
              width = 0.8, -- Change the width
              height = 0.9,
              border = 'none',
              {
                box = 'vertical',
                {
                  win = 'input',
                  height = 1,
                  border = 'rounded',
                  title = '{title} {live} {flags}',
                  title_pos = 'center',
                },
                { win = 'list', title = ' Results ', title_pos = 'center', border = 'rounded' },
              },
              {
                win = 'preview',
                title = '{preview:Preview}',
                width = 0.51, -- Change the preview width
                border = 'rounded',
                title_pos = 'center',
              },
            },
          },
        },
        sources = {
          smart = {
            filter = { cwd = true }, -- only show recent files from current project
          },
          explorer = {
            matcher = { sort_empty = false, fuzzy = true, filename_bonus = true },
            auto_close = true,
            -- focus = 'input',
            win = {
              list = {
                keys = {
                  ['<c-n>'] = 'close',
                },
              },
            },
          },
        },
      },
      animate = { enabled = true },
      bufdelete = { enabled = true },
      debug = { enabled = false },
      input = { enabled = true },
      git = { enabled = true },
      gitbrowse = { enabled = false },
      lazygit = { enabled = true },
      notify = { enabled = true },
      image = { enabled = true },
      notifier = {
        enabled = true,
        render = 'fancy',
        timeout = 2000,
      },
      quickfile = { enabled = false },
      rename = { enabled = true },
      statuscolumn = { enabled = false },
      terminal = { enabled = false },
      toggle = { enabled = false },
      win = { enabled = true },
      styles = {
        notification = {
          wo = { wrap = true }, -- Wrap notifications
        },
      },
    })
  end,
  keys = {
    {
      '<c-n>',
      function()
        Snacks.picker.explorer({ auto_close = true, focus = 'list' })
      end,
      desc = 'Toggle File Explorer',
    },
    {
      '<leader>gg',
      function()
        Snacks.lazygit()
      end,
      desc = 'Lazygit',
    },
    {
      '<leader>bd',
      function()
        Snacks.bufdelete()
      end,
      desc = 'Delete Buffer',
    },
    {
      '<leader>pp',
      function()
        Snacks.picker.smart()
      end,
      desc = 'Open file',
    },
    {
      '<leader>pP',
      function()
        Snacks.picker.files()
      end,
      desc = 'Find files',
    },
    {
      '<leader>*',
      function()
        Snacks.picker.grep_word()
      end,
      desc = '[F]iles [G]rep current string',
    },
    {
      '<leader>/',
      function()
        Snacks.picker.grep()
      end,
      desc = 'Files grep',
    },
    {
      '<leader>b',
      function()
        Snacks.picker.buffers()
      end,
      desc = 'List [B]uffers',
    },
    {
      '<leader>n',
      function()
        Snacks.picker.notifications()
      end,
      desc = 'Show [N]otifications History',
    },
    {
      'gd',
      function()
        Snacks.picker.lsp_definitions()
      end,
      desc = 'Goto Definition',
    },
    {
      'gr',
      function()
        Snacks.picker.lsp_references()
      end,
      desc = 'References',
    },
  },
}
