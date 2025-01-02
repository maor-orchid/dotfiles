-- Auto-completion:
return {
  {
    'saghen/blink.cmp',
    version = '*',
    dependencies = {
      'onsails/lspkind.nvim',
      "saghen/blink.compat",
    },
    event = 'InsertEnter',
    opts_extend = {
      'sources.default',
    },
    ---@module "blink.cmp"
    ---@type blink.cmp.Config
    opts = {
      keymap = {
        ['<CR>'] = { 'accept', 'fallback' },
        ['<C-n>'] = { 'select_next', 'show' },
        ['<Tab>'] = { 'select_next', 'show' },
        ['<S-Tab>'] = { 'select_prev', 'show' },
        ['<C-p>'] = { 'select_prev' },
        ['<C-b>'] = { 'scroll_documentation_up', 'fallback' },
        ['<C-f>'] = { 'scroll_documentation_down', 'fallback' },
      },
      completion = {
        ghost_text = { enabled = true },
        -- list = {
        --   -- Insert items while navigating the completion list.
        --   selection = 'auto_insert',
        --   max_items = 10,
        -- },
        menu = {
          border = 'rounded',
          draw = {
            treesitter = { 'lsp', 'supermaven' },
            columns = {
              { 'label',      'kind_icon', gap = 1 },
              { 'source_name' }
            },
            components = {
              --       label = { width = { max = 30 } },
              kind_icon = {
                ellipsis = false,
                text = function(ctx)
                  local kind_icon = require('lspkind').symbolic(ctx.kind, { mode = 'symbol' })
                  if ctx.source_name == 'supermaven' then
                    kind_icon = ''
                  end
                  return kind_icon
                end,
                highlight = function(ctx)
                  if ctx.source_name == 'supermaven' then
                    return 'BlinkCmpKindSupermaven'
                  end
                  return (require('blink.cmp.completion.windows.render.tailwind').get_hl(ctx) or
                    'BlinkCmpKind') .. ctx.kind
                end,
              },
              source_name = {
                ellipsis = false,
                text = function(ctx)
                  local source_name = ctx.source_name
                  if ctx.source_name == 'supermaven' then
                    source_name = '[SM]'
                  end
                  return source_name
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
        accept = { auto_brackets = { enabled = false } }
      },
      fuzzy = {
        use_typo_resistance = true,
      },

      appearance = {
        use_nvim_cmp_as_default = false,
        nerd_font_variant = 'mono',
      },
      sources = {
        default = { 'lsp', 'path', 'buffer', 'supermaven' },
        providers = {
          supermaven = {
            name = 'supermaven',
            -- kind = '',
            module = "blink.compat.source",
            async = true,
            enabled = true,
            score_offset = 7,
          },
          lsp = {
            name = '[LSP]',
            module = 'blink.cmp.sources.lsp',
            opts = {},
            enabled = true,
            async = false,
            -- fallbacks = { 'buffer' },
            -- transform_items = function(_, items)
            --   print(vim.inspect(items))
            -- end
          },
          buffer = {
            name = '[Buffer]',
            module = 'blink.cmp.sources.buffer',
            opts = {
              -- default to all visible buffers
              get_bufnrs = function()
                return vim
                    .iter(vim.api.nvim_list_wins())
                    :map(function(win) return vim.api.nvim_win_get_buf(win) end)
                    :filter(function(buf) return vim.bo[buf].buftype ~= 'nofile' end)
                    :totable()
              end,
            }
          },
          path = {
            name = '[Path]',
            module = 'blink.cmp.sources.path',
            score_offset = 3,
            fallbacks = { 'buffer' },
            opts = {
              trailing_slash = false,
              label_trailing_slash = true,
              get_cwd = function(context) return vim.fn.expand(('#%d:p:h'):format(context.bufnr)) end,
              show_hidden_files_by_default = false,
            }
          },
        },
        cmdline = function()
          local type = vim.fn.getcmdtype()
          -- Search forward and backward
          if type == '/' or type == '?' then return { 'buffer' } end
          -- Commands
          if type == ':' or type == '@' then return { 'cmdline' } end
          return {}
        end,
      },
    },
  },
  {
    "supermaven-inc/supermaven-nvim",
    event = 'VeryLazy',
    opts = {
      disable_inline_completion = false,
    },
  }
}
