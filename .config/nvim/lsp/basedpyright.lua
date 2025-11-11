vim.lsp.config("basedpyright", {
	on_attach = function(client, _)
		client.server_capabilities.completionProvider = false -- use pyrefly for fast response
		client.server_capabilities.definitionProvider = false -- use pyrefly for fast response
		client.server_capabilities.documentHighlightProvider = false -- use pyrefly for fast response
		client.server_capabilities.renameProvider = false -- use pyrefly as I think it is stable
		client.server_capabilities.semanticTokensProvider = false -- use pyrefly it is more rich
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
