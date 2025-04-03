local methods = vim.lsp.protocol.Methods

local diagnostic_icons = {
  ERROR = '',
  WARN = '',
  HINT = '',
  INFO = '',
}

local M = {}
M.status = {
  clients = {},
  current_status = nil,
}

--- Sets up LSP keymaps and autocommands for the given buffer.
---@param client vim.lsp.Client
---@param bufnr integer
local function on_attach(client, bufnr)
  ---@param lhs string
  ---@param rhs string|function
  ---@param desc string
  ---@param mode? string|string[]
  local function keymap(lhs, rhs, desc, mode)
    mode = mode or 'n'
    vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
  end

  -- -- Set up my code action lightbulb.
  -- require('lightbulb').attach_lightbulb(bufnr, client.id)

  -- keymap('gr', '<Cmd>Telescope lsp_references<CR>', 'Go to references')
  -- keymap('grr', '<cmd>FzfLua lsp_references<cr>', 'vim.lsp.buf.references()')


  -- keymap('<leader>fs', '<cmd>FzfLua lsp_document_symbols<cr>', 'Document symbols')
  -- keymap('<leader>fS', function()
  --   -- Disable the grep switch header.
  --   require('fzf-lua').lsp_live_workspace_symbols { no_header_i = true }
  -- end, 'Workspace symbols')

  keymap('dp', function() vim.diagnostic.jump { count = -1 } end, 'Previous diagnostic')

  keymap('dn', function() vim.diagnostic.jump { count = 1 } end, 'Next diagnostic')

  -- keymap('[e', function()
  --   vim.diagnostic.jump { count = -1, severity = vim.diagnostic.severity.ERROR }
  -- end, 'Previous error')
  --
  -- keymap(']e', function()
  --   vim.diagnostic.jump { count = 1, severity = vim.diagnostic.severity.ERROR }
  -- end, 'Next error')

  -- if client:supports_method(methods.textDocument_definition) then
  --   keymap('gd', '<Cmd>lua vim.lsp.buf.definition()<CR>', 'Go to definition')
  --   -- keymap('gD', '<cmd>FzfLua lsp_definitions<cr>', 'Peek definition')
  --   -- keymap('gd', function()
  --   --   require('fzf-lua').lsp_definitions { jump_to_single_result = true }
  --   -- end, 'Go to definition')
  -- end

  if client:supports_method(methods.textDocument_signatureHelp) then
    local blink_window = require 'blink.cmp.completion.windows.menu'
    local blink = require 'blink.cmp'

    keymap('<leader>k', function()
      -- Close the completion menu first (if open).
      if blink_window.win:is_open() then
        blink.hide()
      end

      vim.lsp.buf.signature_help()
    end, 'Signature help', { 'o', 'n' })
  end

  -- if client:supports_method(methods.textDocument_documentHighlight) then
  --   local under_cursor_highlights_group =
  --       vim.api.nvim_create_augroup('cursor_highlights', { clear = false })
  --   vim.api.nvim_create_autocmd({ 'CursorHold', 'InsertLeave' }, {
  --     group = under_cursor_highlights_group,
  --     desc = 'Highlight references under the cursor',
  --     buffer = bufnr,
  --     callback = vim.lsp.buf.document_highlight,
  --   })
  --   vim.api.nvim_create_autocmd({ 'CursorMoved', 'InsertEnter', 'BufLeave' }, {
  --     group = under_cursor_highlights_group,
  --     desc = 'Clear highlight references',
  --     buffer = bufnr,
  --     callback = vim.lsp.buf.clear_references,
  --   })
  -- end

  if client:supports_method(methods.textDocument_rename) then
    keymap('<leader>rn', '<cmd>lua vim.lsp.buf.rename()<CR>', 'LSP Rename')
  end

  if client:supports_method(methods.textDocument_inlayHint) then
    vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
    vim.keymap.set('n', '<leader>ci', function()
      -- Toggle the hints:
      local enabled = vim.lsp.inlay_hint.is_enabled { bufnr = bufnr }
      vim.lsp.inlay_hint.enable(not enabled, { bufnr = bufnr })

      -- If toggling them on, turn them back off when entering insert mode.
      if not enabled then
        vim.api.nvim_create_autocmd('InsertEnter', {
          buffer = bufnr,
          once = true,
          callback = function()
            vim.lsp.inlay_hint.enable(false, { bufnr = bufnr })
          end,
        })
      end
    end, { buffer = bufnr, desc = 'Toggle inlay hints' })
  end
end

-- Define the diagnostic signs.
for severity, icon in pairs(diagnostic_icons) do
  local hl = 'DiagnosticSign' .. severity:sub(1, 1) .. severity:sub(2):lower()
  vim.fn.sign_define(hl, { text = icon, texthl = hl })
end


-- Diagnostic configuration.
vim.diagnostic.config({
  virtual_lines = false,
  virtual_text = false,
  float = {
    border = 'rounded',
    source = 'if_many',
    -- Show severity icons as prefixes.
    prefix = function(diag)
      local level = vim.diagnostic.severity[diag.severity]
      local prefix = string.format(' %s ', diagnostic_icons[level])
      return prefix, 'Diagnostic' .. level:gsub('^%l', string.upper)
    end,
  },
  -- Disable signs in the gutter.
  signs = {
    text = diagnostic_icons
  }
})

-- Override the virtual text diagnostic handler so that the most severe diagnostic is shown first.
local show_handler = vim.diagnostic.handlers.virtual_text.show
assert(show_handler)
local hide_handler = vim.diagnostic.handlers.virtual_text.hide
vim.diagnostic.handlers.virtual_text = {
  show = function(ns, bufnr, diagnostics, opts)
    table.sort(diagnostics, function(diag1, diag2)
      return diag1.severity > diag2.severity
    end)
    return show_handler(ns, bufnr, diagnostics, opts)
  end,
  hide = hide_handler,
}

local function get_float_opts()
  return {
    border = 'rounded',
    max_height = math.floor(vim.o.lines * 0.5),
    max_width = math.floor(vim.o.columns * 0.4),
  }
end

-- Override hover with custom styling
local hover = vim.lsp.buf.hover
---@diagnostic disable-next-line: duplicate-set-field
vim.lsp.buf.hover = function()
  local opts = get_float_opts()
  return hover(opts)
end

-- Override signature help with custom styling and debouncing
local signature_help = vim.lsp.buf.signature_help
local signature_timer = nil
---@diagnostic disable-next-line: duplicate-set-field
vim.lsp.buf.signature_help = function()
  -- Debounce signature help calls
  if signature_timer then
    signature_timer:stop()
  end

  signature_timer = vim.defer_fn(function()
    local opts = vim.tbl_extend("force", get_float_opts(), { focusable = false })
    pcall(signature_help, opts)
    signature_timer = nil
  end, 50) -- 50ms debounce
end

--- HACK: Override `vim.lsp.util.stylize_markdown` to use Treesitter.
---@param bufnr integer
---@param contents string[]
---@param opts table
---@return string[]
---@diagnostic disable-next-line: duplicate-set-field
vim.lsp.util.stylize_markdown = function(bufnr, contents, opts)
  contents = vim.lsp.util._normalize_markdown(contents, {
    width = vim.lsp.util._make_floating_popup_size(contents, opts),
  })
  vim.bo[bufnr].filetype = 'markdown'
  vim.treesitter.start(bufnr)
  vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, contents)

  return contents
end

-- Update mappings when registering dynamic capabilities.
local register_capability = vim.lsp.handlers[methods.client_registerCapability]
vim.lsp.handlers[methods.client_registerCapability] = function(err, res, ctx)
  local client = vim.lsp.get_client_by_id(ctx.client_id)
  if not client then
    return
  end

  on_attach(client, vim.api.nvim_get_current_buf())

  return register_capability(err, res, ctx)
end

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client then
      M.status.clients[client.id] = {
        name = client.name,
        attached_buffers = client.attached_buffers,
      }
    end
  end,
})

vim.api.nvim_create_autocmd("LspDetach", {
  callback = function(args)
    M.status.clients[args.data.client_id] = nil
  end,
})

function M.configure_server(server, settings)
  local capabilities = vim.lsp.protocol.make_client_capabilities()
  capabilities = require('blink.cmp').get_lsp_capabilities(capabilities)

  -- Add folding capabilities for ufo if available
  capabilities.textDocument.foldingRange = {
    dynamicRegistration = false,
    lineFoldingOnly = true
  }

  -- Setup the server with error handling
  local success, err = pcall(function()
    require('lspconfig')[server].setup(
      vim.tbl_deep_extend('force', {
        capabilities = capabilities,
        silent = true,
        flags = {
          debounce_text_changes = 150,
        },
      }, settings or {})
    )
  end)

  if not success then
    vim.notify(string.format("Failed to configure LSP server %s: %s", server, err), vim.log.levels.ERROR)
  end
end

function M.get_lsp_status()
  local buf = vim.api.nvim_get_current_buf()
  local active_clients = {}

  for _, client in pairs(M.status.clients) do
    if client.attached_buffers and client.attached_buffers[buf] then
      table.insert(active_clients, client.name)
    end
  end

  if #active_clients > 0 then
    return table.concat(active_clients, ", ")
  else
    return nil
  end
end

return M
