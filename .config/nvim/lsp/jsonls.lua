vim.lsp.config("jsonls", {
  settings = {
    jsonls = {
      filetypes = { "json", "jsonc" },
      init_options = {
        provideFormatter = true,
      },
    },
    json = {
      validate = { enable = true },
    },
  },
})
