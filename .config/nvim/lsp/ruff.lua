vim.lsp.config("ruff", {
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
