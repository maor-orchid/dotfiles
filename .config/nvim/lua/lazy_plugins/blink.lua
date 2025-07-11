-- Auto-completion:
return {
  {
    'saghen/blink.cmp',
    version = '*',
    dependencies = {
      'onsails/lspkind.nvim',
      'saghen/blink.compat',
      'Kaiser-Yang/blink-cmp-avante',
      'fang2hou/blink-copilot',
    },
    event = 'InsertEnter',
    opts_extend = {
      'sources.default',
    },
    opts = {
      keymap = {
        preset = 'super-tab',
        ['<Tab>'] = {
          function(cmp)
            if vim.b[vim.api.nvim_get_current_buf()].nes_state then
              cmp.hide()
              return require('copilot-lsp.nes').apply_pending_nes()
            end
            return cmp.select_and_accept()
          end,
          'snippet_forward',
          'fallback',
        },
      },
      cmdline = {
        enabled = true,
        completion = {
          ghost_text = {
            enabled = true,
          },
          menu = {
            auto_show = true,
          },
          list = {
            selection = {
              preselect = false,
            },
          },
        },
        sources = function()
          local type = vim.fn.getcmdtype()
          -- Search forward and backward
          if type == '/' or type == '?' then
            return { 'buffer' }
          end
          -- Commands
          if type == ':' or type == '@' then
            return { 'cmdline' }
          end
          return {}
        end,
      },
      completion = {
        ghost_text = {
          enabled = true,
          show_with_selection = true,
          show_without_selection = true,
          show_with_menu = true,
        },
        menu = {
          border = 'rounded',
          draw = {
            treesitter = { 'lsp', 'copilot' },
            columns = {
              { 'label', 'kind_icon', gap = 1 },
              { 'source_name' },
            },
            components = {
              -- ellipsis = false,
              -- label = { width = { max = 30 } },
              kind_icon = {
                ellipsis = false,
                text = function(ctx)
                  local lspkind = require('lspkind')
                  lspkind.init({
                    symbol_map = {
                      Copilot = '',
                    },
                  })
                  local icon = ctx.kind_icon
                  if vim.tbl_contains({ 'Path' }, ctx.source_name) then
                    local dev_icon, _ = require('nvim-web-devicons').get_icon(ctx.label)
                    if dev_icon then
                      icon = dev_icon
                    end
                  else
                    icon = require('lspkind').symbolic(ctx.kind, {
                      mode = 'symbol',
                    })
                  end

                  return icon .. ctx.icon_gap
                end,
              },
              -- kind_icon = {
              --   ellipsis = false,
              --   text = function(ctx)
              --     local kind_icon = require('lspkind').symbolic(ctx.kind, { mode = 'symbol' })
              --     if ctx.source_name == 'co' then
              --       kind_icon = ''
              --     end
              --     return kind_icon
              --   end,
              -- },
              -- source_name = {
              --   ellipsis = false,
              --   text = function(ctx)
              --     local source_name = ctx.source_name
              --     if ctx.source_name == 'supermaven' then
              --       source_name = '[SM]'
              --     end
              --     return source_name
              --   end,
              -- },
            },
          },
        },
        documentation = {
          auto_show = true,
          window = { border = 'rounded' },
        },
        keyword = {
          range = 'full',
        },
        -- Disable auto brackets
        accept = {
          create_undo_point = true,
          auto_brackets = { enabled = false },
        },
      },

      appearance = {
        use_nvim_cmp_as_default = false,
        nerd_font_variant = 'mono',
        -- Blink does not expose its default kind icons so you must copy them all (or set your custom ones) and add Copilot
        kind_icons = {
          Copilot = '',
          Text = '󰉿',
          Method = '󰊕',
          Function = '󰊕',
          Constructor = '󰒓',

          Field = '󰜢',
          Variable = '󰆦',
          Property = '󰖷',

          Class = '󱡠',
          Interface = '󱡠',
          Struct = '󱡠',
          Module = '󰅩',

          Unit = '󰪚',
          Value = '󰦨',
          Enum = '󰦨',
          EnumMember = '󰦨',

          Keyword = '󰻾',
          Constant = '󰏿',

          Snippet = '󱄽',
          Color = '󰏘',
          File = '󰈔',
          Reference = '󰬲',
          Folder = '󰉋',
          Event = '󱐋',
          Operator = '󰪚',
          TypeParameter = '󰬛',
        },
      },
      sources = {
        default = { 'avante', 'lsp', 'path', 'buffer', 'copilot' },
        providers = {
          avante = {
            module = 'blink-cmp-avante',
            name = 'Avante',
          },
          -- supermaven = {
          --   name = 'supermaven',
          --   -- kind = '',
          --   module = "blink.compat.source",
          --   async = true,
          --   enabled = true,
          --   score_offset = 90,
          --   transform_items = function(_, items)
          --     local CompletionItemKind = require('blink.cmp.types').CompletionItemKind
          --     local kind_idx = #CompletionItemKind + 1
          --     CompletionItemKind[kind_idx] = 'Supermaven'
          --     for _, item in ipairs(items) do
          --       item.kind = kind_idx
          --     end
          --     return items
          --   end,
          -- },
          copilot = {
            name = '[AI]',
            module = 'blink-copilot',
            score_offset = 90,
            async = true,
            transform_items = function(_, items)
              local CompletionItemKind = require('blink.cmp.types').CompletionItemKind
              local kind_idx = #CompletionItemKind + 1
              CompletionItemKind[kind_idx] = 'Copilot'
              for _, item in ipairs(items) do
                item.kind = kind_idx
              end
              return items
            end,
          },
          lsp = {
            name = '[LSP]',
            module = 'blink.cmp.sources.lsp',
            opts = {},
            enabled = true,
            async = false,
            fallbacks = { 'buffer' },
          },
          buffer = {
            name = '[Buffer]',
            module = 'blink.cmp.sources.buffer',
            opts = {
              -- default to all visible buffers
              get_bufnrs = function()
                return vim
                  .iter(vim.api.nvim_list_wins())
                  :map(function(win)
                    return vim.api.nvim_win_get_buf(win)
                  end)
                  :filter(function(buf)
                    return vim.bo[buf].buftype ~= 'nofile'
                  end)
                  :totable()
              end,
            },
          },
          path = {
            name = '[Path]',
            module = 'blink.cmp.sources.path',
            score_offset = 3,
            fallbacks = { 'buffer' },
            opts = {
              trailing_slash = false,
              label_trailing_slash = true,
              get_cwd = function(context)
                return vim.fn.expand(('#%d:p:h'):format(context.bufnr))
              end,
              show_hidden_files_by_default = false,
            },
          },
        },
      },
    },
  },
  {
    'copilotlsp-nvim/copilot-lsp',
    enabled = true,
    init = function()
      vim.g.copilot_nes_debounce = 500
      vim.lsp.enable('copilot_ls')
      vim.keymap.set('n', '<tab>', function()
        local _ = require('copilot-lsp.nes').walk_cursor_start_edit() or (require('copilot-lsp.nes').apply_pending_nes() and require('copilot-lsp.nes').walk_cursor_end_edit())
      end)
      -- Clear copilot suggestion with Esc if visible, otherwise preserve default Esc behavior
      vim.keymap.set('n', '<esc>', function()
        if not require('copilot-lsp.nes').clear() then
          -- fallback to other functionality
        end
      end, { desc = 'Clear Copilot suggestion or fallback' })
    end,
  },
}
-- {
--   "supermaven-inc/supermaven-nvim",
--   event = 'VeryLazy',
--   opts = {
--     disable_inline_completion = true,
--   },
-- }
