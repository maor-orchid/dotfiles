local misc = vim.api.nvim_create_augroup('Misc', { clear = true })

-- highligh on yank
vim.api.nvim_create_autocmd('TextYankPost', {
  group = misc,
  pattern = '*',
  callback = function()
    vim.hl.on_yank({ higroup = 'IncSearch', timeout = 350, on_visual = true })
  end,
})

-- jinja
vim.api.nvim_create_autocmd('FileType', {
  group = misc,
  pattern = { 'html.javascript', 'html', 'js', 'javascript' },
  callback = function()
    -- Skip if already marked as jinja
    if vim.bo.filetype:match('%.jinja$') then
      return
    end

    -- Compile regex once
    local jinja_patterns = {
      vim.regex([=[{%.*%}]=]), -- {% ... %}
      vim.regex([=[{{.*}}]=]), -- {{ ... }}
      vim.regex([=[{#.*#}]=])  -- {# ... #} (comments)
    }

    -- Check first 100 lines for jinja syntax
    local lines = vim.api.nvim_buf_get_lines(0, 0, 100, false)
    for _, line in ipairs(lines) do
      for _, pattern in ipairs(jinja_patterns) do
        if pattern:match_str(line) then
          vim.bo.filetype = vim.bo.filetype .. '.jinja'
          return
        end
      end
    end
  end,
})

local ftypes = vim.api.nvim_create_augroup('FileTypes', { clear = true })
vim.api.nvim_create_autocmd('FileType', {
  group = ftypes,
  pattern = { 'yaml', 'lua' },
  callback = function()
    vim.bo.tabstop = 2
    vim.bo.shiftwidth = 2
    vim.bo.softtabstop = 2
    vim.bo.expandtab = true
    vim.wo.number = true
  end,
})

vim.api.nvim_create_autocmd('FileType', {
  group = ftypes,
  pattern = 'python',
  callback = function()
    vim.bo.tabstop = 4
    vim.bo.shiftwidth = 4
    vim.bo.softtabstop = 4
    vim.bo.expandtab = true
    vim.bo.textwidth = 120
    vim.wo.number = true
    vim.api.nvim_set_hl(0, '@sql', { bg = '#282828' })
  end,
})

vim.api.nvim_create_autocmd('FileType', {
  group = ftypes,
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
  group = ftypes,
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

local function join_spaceless()
  local line = vim.fn.getline('.')
  local last_char = line:sub(-1)

  if last_char == '(' or last_char == '[' or last_char == '{' then
    vim.cmd('normal! gJ')

    -- Check if character under cursor is whitespace
    local col = vim.fn.col('.')
    local char_under_cursor = vim.fn.matchstr(vim.fn.getline('.'), '\\%' .. col .. 'c.')

    if char_under_cursor:match('%s') then
      vim.cmd('normal! dw')
    end
  else
    vim.cmd('normal! J')
  end
end

vim.keymap.set('n', 'J', join_spaceless, { noremap = true, silent = true })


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

  local start_line = options.line1 - 1 or vim.fn.line('.') - 1
  local end_line = options.line2 - 1 or vim.fn.line('.') - 1

  for linenr = start_line, end_line do
    local diag = vim.diagnostic.get(0, { lnum = linenr })
    if #diag == 0 then
      -- No diagnostics on this line, skip
      goto continue
    end

    local source = diag[1].source
    if not ignore_decl_per_source[source] then
      vim.notify('Cannot find ignore type for: ' .. (source or "unknown"), vim.log.levels.WARN)
      goto continue
    end

    local line = vim.api.nvim_buf_get_lines(0, linenr, linenr + 1, true)[1]
    local ignore_decl = ignore_decl_per_source[source]
    local ignore_decl_expr = '^(.*)%s*' .. comment_str .. '%s*' .. ignore_decl
    local match = line:match(ignore_decl_expr)

    if match then
      -- Remove existing ignore comment
      vim.api.nvim_buf_set_text(0, linenr, 0, linenr, #line, { match })
    else
      -- Add ignore comment
      local formatted_ignore = '  ' .. comment_str .. ignore_decl
      vim.api.nvim_buf_set_text(0, linenr, #line, linenr, #line, { formatted_ignore })
    end

    ::continue::
  end
end

vim.api.nvim_create_user_command('AddIgnoreType', add_ignore_type, { range = true })

vim.keymap.set({ 'n', 'v' }, '<TAB>', '<cmd>AddIgnoreType<cr>', { silent = true })

local progress = vim.defaulttable()
local spinner = { "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏" }
local notify_timers = {}

vim.api.nvim_create_autocmd("LspProgress", {
  ---@param ev {data: {client_id: integer, params: lsp.ProgressParams}}
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    local value = ev.data.params
        .value --[[@as {percentage?: number, title?: string, message?: string, kind: "begin" | "report" | "end"}]]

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

    -- Debounce notifications to reduce UI updates
    if notify_timers[client.id] then
      vim.loop.timer_stop(notify_timers[client.id])
    end

    notify_timers[client.id] = vim.defer_fn(function()
      vim.notify(table.concat(msg, "\n"), "info", {
        id = "lsp_progress_" .. client.id,
        title = client.name,
        opts = function(notif)
          notif.icon = #progress[client.id] == 0 and " "
              or spinner[math.floor(vim.uv.hrtime() / (1e6 * 80)) % #spinner + 1]
        end,
      })

      -- Clean up completed progress
      if #progress[client.id] == 0 then
        notify_timers[client.id] = nil
      end
    end, 100)
  end,
})
