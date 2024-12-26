local misc = vim.api.nvim_create_augroup('Misc', { clear = true })

-- highligh on yank
vim.api.nvim_create_autocmd('TextYankPost', {
  group = misc,
  pattern = '*',
  callback = function()
    vim.highlight.on_yank({ higroup = 'IncSearch', timeout = 350, on_visual = true })
  end,
})

-- jinja
vim.api.nvim_create_autocmd('FileType', {
  group = misc,
  pattern = { 'html.javascript', 'html', 'js', 'javascript' },
  callback = function()
    if vim.o.filetype:match('.jinja$') then
      return
    end
    local regex = vim.regex([=[{%.*%}\|{{.*}}]=])
    for _, line in ipairs(vim.api.nvim_buf_get_lines(0, 0, 100, false)) do
      if regex:match_str(line) then
        vim.o.filetype = vim.o.filetype .. '.jinja'
        return
      end
    end
  end,
})

local ftypes = vim.api.nvim_create_augroup('ftypes', { clear = true })
vim.api.nvim_create_autocmd('FileType', {
  group = ftypes,
  pattern = { 'yaml', 'lua' },
  callback = function()
    vim.api.nvim_set_option_value('ts', 2, { scope = 'local', buf = 0 })
    vim.api.nvim_set_option_value('sts', 2, { scope = 'local', buf = 0 })
    vim.api.nvim_set_option_value('sw', 2, { scope = 'local', buf = 0 })
    vim.api.nvim_set_option_value('expandtab', true, { scope = 'local', buf = 0 })
    vim.api.nvim_set_option_value('number', true, { scope = 'local', win = 0 })
  end,
})

vim.api.nvim_create_autocmd('FileType', {
  group = ftypes,
  pattern = 'python',
  callback = function()
    vim.api.nvim_set_option_value('ts', 4, { scope = 'local', buf = 0 })
    vim.api.nvim_set_option_value('sts', 4, { scope = 'local', buf = 0 })
    vim.api.nvim_set_option_value('sw', 4, { scope = 'local', buf = 0 })
    vim.api.nvim_set_option_value('expandtab', true, { scope = 'local', buf = 0 })
    vim.api.nvim_set_option_value('textwidth', 120, { scope = 'local', buf = 0 })
    vim.api.nvim_set_option_value('number', true, { scope = 'local', win = 0 })
    vim.api.nvim_set_hl(0, '@sql', { bg = '#282828' })
  end,
})


local filetypes = vim.api.nvim_create_augroup('FileTypes', { clear = true })

vim.api.nvim_create_autocmd('FileType', {
  group = filetypes,
  pattern = { 'html.javascript', 'html', 'js', 'javascript', 'json' },
  callback = function(args)
    if args.match == 'html' or args.match == 'html.javascript' then
      vim.cmd([[
        call SyntaxRange#Include('@begin=js@', '@end=js@', 'javascript', 'SpecialComment')
        call SyntaxRange#Include('<script>', '</script>', 'javascript', 'SpecialComment')
      ]])
    end
    vim.bo.tabstop = 4
    vim.bo.expandtab = true
    vim.bo.shiftwidth = 4
    vim.bo.softtabstop = 4
    vim.bo.textwidth = 10000
  end,
})

vim.api.nvim_create_autocmd('BufRead', {
  group = filetypes,
  pattern = { '*.jupyter' },
  callback = function()
    vim.bo.filetype = 'python'
  end,
})

vim.api.nvim_create_user_command('TSReload', function()
  vim.cmd([[
      write
      edit
      TSBufEnable highlight
  ]])
end, {})

vim.cmd([[
augroup replacegJ
	fun! JoinSpaceless()
		if getline('.')[-1:-1] == '(' || getline('.')[-1:-1] == '[' || getline('.')[-1:-1] == '{'
			execute 'normal! gJ'
			" Character under cursor is whitespace?
			if matchstr(getline('.'), '\%' . col('.') . 'c.') =~ '\s'
				" Then remove it!
				execute 'normal dw'
			endif
		else
			execute 'normal! J'
		endif
	endfun

	" Map it to a key
	nnoremap J :call JoinSpaceless()<CR>
augroup end
]])


local ignore_decl_per_source = {
  ['Pyright'] = 'type: ignore',
  ['basedpyright'] = 'type: ignore',
  ['mypy'] = 'type: ignore',
  ['flake8'] = 'noqa',
  ['pyflakes'] = 'noqa',
  ['ruff'] = 'noqa',
  ['pycodestyle'] = 'noqa',
  ['pylsp'] = 'noqa',
  ['Lua Diagnostics.'] = '-@diagnostic disable-line',
  ['Lua Syntax Check.'] = '-@diagnostic disable-line',
}

local function add_ignore_type(options)
  local comment_str = vim.bo.commentstring:gsub('%%s', ''):gsub('%s+', '')
  if not comment_str then
    return
  end
  for linenr = (options.line1 - 1 or vim.fn.line('.') - 1), (options.line2 - 1 or vim.fn.line('.') - 1) do
    local diag = vim.diagnostic.get(0, { lnum = linenr })
    if #diag > 0 and ignore_decl_per_source[diag[1].source] == nil then
      dump('cannot find ignore type: ', diag[1].source)
    end
    (function()
      for source, ignore_decl in pairs(ignore_decl_per_source) do
        local line = vim.api.nvim_buf_get_lines(0, linenr, linenr + 1, true)[1]
        local ignore_decl_expr = '^(.*)%s*' .. comment_str .. '%s*' .. ignore_decl
        local match = line:match(ignore_decl_expr)
        ignore_decl = '  ' .. comment_str .. ignore_decl
        -- if string.sub(line, -#ignore_decl, -1) == ignore_decl then
        if match then
          vim.api.nvim_buf_set_text(0, linenr, 0, linenr, #line, { match })
          return
        elseif #diag > 0 and diag[1].source == source then
          vim.api.nvim_buf_set_text(0, linenr, #line, linenr, #line, { ignore_decl })
          return
        end
      end
    end)()
  end
end

vim.api.nvim_create_user_command('AddIgnoreType', add_ignore_type, { range = true })

vim.keymap.set({ 'n', 'v' }, '<TAB>', '<cmd>AddIgnoreType<cr>', { silent = true })

---@type table<number, {token:lsp.ProgressToken, msg:string, done:boolean}[]>
local progress = vim.defaulttable()
vim.api.nvim_create_autocmd("LspProgress", {
  ---@param ev {data: {client_id: integer, params: lsp.ProgressParams}}
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    local value = ev.data.params.value --[[@as {percentage?: number, title?: string, message?: string, kind: "begin" | "report" | "end"}]]
    if not client or type(value) ~= "table" then
      return
    end
    local p = progress[client.id]

    for i = 1, #p + 1 do
      if i == #p + 1 or p[i].token == ev.data.params.token then
        p[i] = {
          token = ev.data.params.token,
          msg = ("[%3d%%] %s%s"):format(
            value.kind == "end" and 100 or value.percentage or 100,
            value.title or "",
            value.message and (" **%s**"):format(value.message) or ""
          ),
          done = value.kind == "end",
        }
        break
      end
    end

    local msg = {} ---@type string[]
    progress[client.id] = vim.tbl_filter(function(v)
      return table.insert(msg, v.msg) or not v.done
    end, p)

    local spinner = { "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏" }
    vim.notify(table.concat(msg, "\n"), "info", {
      id = "lsp_progress",
      title = client.name,
      opts = function(notif)
        notif.icon = #progress[client.id] == 0 and " "
          or spinner[math.floor(vim.uv.hrtime() / (1e6 * 80)) % #spinner + 1]
      end,
    })
  end,
})
