-- Auto-completion:
return {
  'saghen/blink.cmp',
  version = 'v2.*',
  build = 'cargo  build --release',

  dependencies = {
    'onsails/lspkind.nvim',
    'fang2hou/blink-copilot',
    -- 'saghen/blink.compat',
    -- 'Kaiser-Yang/blink-cmp-avante',
  },
  opts = {
    fuzzy = {
      frecency = {
        enabled = true,
      },
      use_proximity = true,
    },
    keymap = {
      preset = 'super-tab',
      ['<Tab>'] = {
        function() -- sidekick net edit suggestion
          return require('sidekick').nes_jump_or_apply()
        end,
        'select_and_accept',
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
      default = { 'lsp', 'path', 'buffer', 'copilot' },
      providers = {
        -- avante = {
        --   module = 'blink-cmp-avante',
        --   name = 'Avante',
        -- },
        copilot = {
          name = '[AI]',
          module = 'blink-copilot',
          score_offset = 100,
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
          score_offset = 95,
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
}
