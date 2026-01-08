-- vim.lsp.config("basedpyright", {
-- 	on_attach = function(client, _)
-- 		client.server_capabilities.completionProvider = false -- use pyrefly for fast response
-- 		client.server_capabilities.definitionProvider = false -- use pyrefly for fast response
-- 		client.server_capabilities.documentHighlightProvider = false -- use pyrefly for fast response
-- 		client.server_capabilities.renameProvider = false -- use pyrefly as I think it is stable
-- 		client.server_capabilities.semanticTokensProvider = false -- use pyrefly it is more rich
-- 		client.server_capabilities.referencesProvider = false -- use pyrefly for fast response
-- 	end,
-- 	settings = {
-- 		basedpyright = {
-- 			disableOrganizeImports = true,
-- 			analysis = {
-- 				autoImportCompletions = true,
-- 				autoSearchPaths = true,
-- 				diagnosticMode = "openFilesOnly",
-- 				useLibraryCodeForTypes = true,
-- 				typeCheckingMode = "recommended",
-- 				diagnosticSeverityOverrides = {
-- 					strictDictionaryInference = "warning",
-- 					reportMissingImports = "error",
-- 					reportUndefinedVariable = "error",
-- 					reportUnusedExpression = "warning",
-- 					reportCallIssue = "error",
-- 					reportIndexIssue = "error",
-- 					reportUnhashable = "error",
-- 					reportUnusedExcept = "error",
-- 					reportPossiblyUnboundVariable = "error",
-- 					reportDuplicateImport = "error",
-- 					reportUnusedImport = "warning",
-- 					reportUnusedVariable = "warning",
-- 					reportDeprecated = false,
-- 					reportImplicitOverride = false,
-- 					reportUnknownVariableType = false,
-- 					reportOptionalMemberAccess = false,
-- 					reportUnusedCallResult = false,
-- 					reportAny = false,
-- 					reportUninitializedInstanceVariable = false,
-- 					reportExplicitAny = false,
-- 					reportCallInDefaultInitializer = false,
-- 				},
-- 			},
-- 		},
-- 	},
-- })
vim.lsp.config("basedpyright", {
  on_attach = function(client, _)
    if client.name ~= "basedpyright" then
      return
    end

    -- Turn OFF everything that would duplicate pyrefly,
    -- keep diagnostics + (optionally) hover.

    client.server_capabilities.completionProvider = false
    client.server_capabilities.definitionProvider = false
    client.server_capabilities.documentHighlightProvider = false
    client.server_capabilities.renameProvider = false
    client.server_capabilities.semanticTokensProvider = false
    client.server_capabilities.referencesProvider = false

    -- I’d also turn these off to fully avoid duplication:
    client.server_capabilities.documentSymbolProvider = false
    client.server_capabilities.workspaceSymbolProvider = false
    client.server_capabilities.codeActionProvider = false
    client.server_capabilities.signatureHelpProvider = false
    client.server_capabilities.documentFormattingProvider = false
    client.server_capabilities.documentRangeFormattingProvider = false

    -- Keep hover if you like its type info:
    -- client.server_capabilities.hoverProvider = true  (or just don’t touch it)
  end,
  settings = {
    basedpyright = {
      disableOrganizeImports = true,
      analysis = {
        autoImportCompletions = true,
        autoSearchPaths = true,
        diagnosticMode = "openFilesOnly",
        useLibraryCodeForTypes = true,
        typeCheckingMode = "recommended",
        diagnosticSeverityOverrides = {
          strictDictionaryInference = "warning",
          reportMissingImports = "error",
          reportUndefinedVariable = "error",
          reportUnusedExpression = "warning",
          reportCallIssue = "error",
          reportIndexIssue = "error",
          reportUnhashable = "error",
          reportUnusedExcept = "error",
          reportPossiblyUnboundVariable = "error",
          reportDuplicateImport = "error",
          reportUnusedImport = "warning",
          reportUnusedVariable = "warning",
          reportDeprecated = false,
          reportImplicitOverride = false,
          reportUnknownVariableType = false,
          reportOptionalMemberAccess = false,
          reportUnusedCallResult = false,
          reportAny = false,
          reportUninitializedInstanceVariable = false,
          reportExplicitAny = false,
          reportCallInDefaultInitializer = false,
        },
      },
    },
  },
})
