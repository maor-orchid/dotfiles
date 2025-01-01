return {
  {
    'neovim/nvim-lspconfig',
    event = { 'BufReadPre', 'BufNewFile' },
    config = function()
      require('lspconfig.ui.windows').default_options.border = 'rounded'

      local configure_server = require('lsp_utils').configure_server

      -- Servers without extra configuration.
      configure_server('helm_ls')
      configure_server('gopls')
      configure_server('taplo')
      configure_server('yamlls', {
        settings = {
          yaml = {
            keyOrdering = false,
          },
        },
      })

      configure_server('ruff', {
        init_options = {
          settings = {
            lint = {
              enable = true,
            },
            format = {
              enable = true,
            },
          },
        },
      })

      configure_server('basedpyright', {
        settings = {
          basedpyright = {
            disableOrganizeImports = true,
            analysis = {
              typeCheckingMode = 'recommended',
              diagnosticSeverityOverrides = {
                strictDictionaryInference           = 'warning',
                reportMissingImports                = 'error',
                reportUndefinedVariable             = 'error',
                reportUnusedExpression              = 'warning',
                reportCallIssue                     = 'error',
                reportIndexIssue                    = 'error',
                reportUnhashable                    = 'error',
                reportUnusedExcept                  = 'error',
                reportPossiblyUnboundVariable       = 'error',
                reportDuplicateImport               = 'error',
                reportUnusedImport                  = 'warning',
                reportUnusedVariable                = 'warning',
                reportDeprecated                    = false,
                reportImplicitOverride              = false,
                reportUnknownVariableType           = false,
                reportOptionalMemberAccess          = false,
                reportUnusedCallResult              = false,
                reportAny                           = false,
                reportUninitializedInstanceVariable = false,
                reportExplicitAny                   = false,
                reportCallInDefaultInitializer      = false,
              }
            }
          }
        }
      })

      configure_server('lua_ls', {
        ---@param client vim.lsp.Client
        on_init = function(client)
          local path = client.workspace_folders
              and client.workspace_folders[1]
              and client.workspace_folders[1].name
          if
              not path
              or not (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc'))
          then
            client.config.settings = vim.tbl_deep_extend('force', client.config.settings, {
              Lua = {
                runtime = {
                  version = 'LuaJIT',
                },
                workspace = {
                  checkThirdParty = false,
                  library = {
                    vim.env.VIMRUNTIME,
                    '${3rd}/luv/library',
                  },
                },
              },
            })
            client:notify(
              vim.lsp.protocol.Methods.workspace_didChangeConfiguration,
              { settings = client.config.settings }
            )
          end

          return true
        end,
        settings = {
          Lua = {
            -- Using stylua for formatting.
            -- format = { enable = false },
            hint = {
              enable = true,
              arrayIndex = 'Disable',
            },
            telemetry = { enable = false },
          },
        },
      })
      configure_server('jsonls', {
        settings = {
          jsonls = {
            filetypes = { 'json', 'jsonc' },
            init_options = {
              provideFormatter = true
            }
          },
          json = {
            validate = { enable = true },
          },
        },
      })
      configure_server('bashls', {
        settings = {
          bashls = {
            filetypes = { 'sh', 'zsh' },
          },
        },
      })
    end,
  },
}
