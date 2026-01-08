-- vim.lsp.config("pyrefly", {
-- 	on_attach = function(client, _)
-- 		client.server_capabilities.codeActionProvider = false -- basedpyright has more kinds
-- 		client.server_capabilities.documentSymbolProvider = false -- basedpyright has more kinds
-- 		client.server_capabilities.hoverProvider = false -- basedpyright has more kinds
-- 		client.server_capabilities.inlayHintProvider = false -- basedpyright has more kinds
-- 		client.server_capabilities.referencesProvider = true -- basedpyright has more kinds
-- 		client.server_capabilities.signatureHelpProvider = false -- basedpyright has more kinds
-- 	end,
-- })
--
vim.lsp.config("pyrefly", {
  on_attach = function(client, _)
    if client.name ~= "pyrefly" then
      return
    end

    -- Let pyrefly do navigation & refs & hover & completion, etc.
    -- Only turn things OFF here if you *really* prefer basedpyright’s version.

    -- Example: if you want Ruff to own formatting, turn off pyrefly formatting:
    client.server_capabilities.documentFormattingProvider = false
    client.server_capabilities.documentRangeFormattingProvider = false

    -- Make sure references are on (correct field name!):
    client.server_capabilities.referencesProvider = true
  end,
})
