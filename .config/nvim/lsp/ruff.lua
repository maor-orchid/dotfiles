-- vim.lsp.config("ruff", {
-- 	on_attach = function(client, _)
-- 		-- lsp use ruff to formatter
-- 		client.server_capabilities.documentFormattingProvider = false -- enable vim.lsp.buf.format()
-- 		client.server_capabilities.documentRangeFormattingProvider = false -- formatting will be used by confirm.nvim
-- 		client.server_capabilities.hoverProvider = false -- use basedpyrigt
-- 	end,
-- 	init_options = {
-- 		settings = {
-- 			showSyntaxErrors = true,
-- 			organizeImports = true,
-- 			lint = {
-- 				enable = true,
-- 			},
-- 			format = {
-- 				preview = false,
-- 				enable = true,
-- 			},
-- 		},
-- 	},
-- 	single_file_support = false,
-- })
--
vim.lsp.config("ruff", {
  on_attach = function(client, _)
    if client.name ~= "ruff" then
      return
    end

    -- Let Ruff do formatting & code actions:
    -- (leave these true / don’t touch them OR explicitly set true)
    client.server_capabilities.documentFormattingProvider = true
    client.server_capabilities.documentRangeFormattingProvider = true

    -- Turn off things we don’t want from Ruff:
    client.server_capabilities.hoverProvider = false
    client.server_capabilities.definitionProvider = false
    client.server_capabilities.referencesProvider = false
    client.server_capabilities.documentSymbolProvider = false
    client.server_capabilities.workspaceSymbolProvider = false
    client.server_capabilities.renameProvider = false
    client.server_capabilities.documentHighlightProvider = false
    client.server_capabilities.completionProvider = false
    client.server_capabilities.signatureHelpProvider = false
  end,
  init_options = {
    settings = {
      showSyntaxErrors = true,
      organizeImports = true,
      lint = { enable = true },
      format = { preview = false, enable = true },
    },
  },
  single_file_support = false,
})
