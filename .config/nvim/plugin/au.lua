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
    vim.api.nvim_buf_set_option(0, 'ts', 2)
    vim.api.nvim_buf_set_option(0, 'sts', 2)
    vim.api.nvim_buf_set_option(0, 'sw', 2)
    vim.api.nvim_buf_set_option(0, 'expandtab', true)
    vim.api.nvim_win_set_option(0, 'number', true)
  end,
})

vim.api.nvim_create_autocmd('FileType', {
  group = ftypes,
  pattern = 'python',
  callback = function()
    vim.api.nvim_buf_set_option(0, 'ts', 4)
    vim.api.nvim_buf_set_option(0, 'sts', 4)
    vim.api.nvim_buf_set_option(0, 'sw', 4)
    vim.api.nvim_buf_set_option(0, 'expandtab', true)
    vim.api.nvim_buf_set_option(0, 'textwidth', 120)
    vim.api.nvim_win_set_option(0, 'number', true)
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
