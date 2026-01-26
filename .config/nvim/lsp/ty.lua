return {
	on_attach = function(client, _)
		if client.name ~= "ty" then
			return
		end

		-- Let pyrefly do navigation & refs & hover & completion, etc.
		-- Only turn things OFF here if you *really* prefer basedpyright’s version.

		-- Example: if you want Ruff to own formatting, turn off pyrefly formatting:
		client.server_capabilities.documentFormattingProvider = false
		client.server_capabilities.documentRangeFormattingProvider = false
		-- client.server_capabilities.completionProvider = true

		client.server_capabilities.codeActionProvider = true
		client.server_capabilities.referencesProvider = true
	end,
}
