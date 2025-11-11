vim.lsp.config("ruff", {
	on_attach = function(client, _)
		-- lsp use ruff to formatter
		client.server_capabilities.documentFormattingProvider = false -- enable vim.lsp.buf.format()
		client.server_capabilities.documentRangeFormattingProvider = false -- formatting will be used by confirm.nvim
		client.server_capabilities.hoverProvider = false -- use basedpyrigt
	end,
	init_options = {
		settings = {
			showSyntaxErrors = true,
			organizeImports = true,
			lint = {
				enable = true,
			},
			format = {
				preview = false,
				enable = true,
			},
		},
	},
	single_file_support = false,
})
