vim.loader.enable()


vim.g.mapleader = " "


if vim.fn.has('termguicolors') then
  vim.opt.termguicolors = true
end

if vim.fn.has('nvim') then
  vim.fn.environ()['NVIM_TUI_ENABLE_TRUE_COLOR'] = 1
end

vim.o.foldlevel = 99 -- Sets the initial fold level. A large value ensures most folds are expanded by default (useful for the ufo provider).
vim.o.foldlevelstart = 99 -- Defines the fold level when a buffer is opened. A high value keeps folds expanded initially.
vim.o.foldcolumn = '1' -- Enables a column to show fold markers.

vim.opt.fillchars = { -- Specifies characters used for various UI elements.
  fold = " ", -- Placeholder character for folds.
  foldopen = "", -- Icon to indicate an open fold.
  foldclose = "", -- Icon to indicate a closed fold.
  foldsep = " ", -- Separator between fold markers.
  diff = "╱", -- Character for the diff view.
  eob = " ", -- Placeholder for empty lines at the end of the buffer.
}

vim.opt.foldminlines = 10                          -- minimum number of lines for a fold to be worth showing in the UI.

vim.opt.swapfile = false                           -- Enables writing to a swap file.
vim.opt.showcmd = true                             -- Shows (partial) command in status line.
vim.opt.showmode = false                           -- Shows the current mode in the command line.
vim.opt.mouse = 'a'                                -- Enables mouse support.
vim.opt.showmatch = true                           -- Show matching brackets.
vim.opt.ruler = true                               -- Show the line and column numbers of the cursor
vim.opt.smartcase = true                           -- Makes searches case-sensitive if uppercase letters are used.
vim.opt.incsearch = true                           -- Highlights matches as you type during a search.
vim.opt.autowrite = true                           -- Automatically saves the file before certain commands like `:next`.
vim.opt.history = 10000                            -- Store 10000 lines in the history
vim.opt.backspace = 'indent,eol,start'             -- Allows backspacing over indentation, line breaks, and the start of insert mode.
vim.opt.smartindent = true                         -- Enables smart indentation for new lines.
vim.opt.autoindent = true                          -- Copies indentation from the current line when starting a new one.
vim.opt.backup = false                             -- Disables creation of backup files.
vim.opt.number = true                              -- Displays line numbers.
vim.opt.textwidth = 120                            -- Wraps text at 120 characters.
vim.opt.tabpagemax = 30                            -- Sets the maximum number of tab pages allowed.
vim.opt.hlsearch = true                            -- Highlights all search matches.
vim.opt.laststatus = 2                             -- Always show the status line. (0: never 1: at least two windows 2: always 3: always and ONLY the last window)
vim.opt.encoding = 'utf-8'                         -- Sets the default character encoding to UTF-8.
vim.opt.so = 5                                     --cursor cant get closer than 5 lines to end of screen
vim.opt.spell = true                               -- Enables spell checking.
vim.opt.spelllang = { 'en_us' }                    -- Sets the spell checking language to American English.
vim.opt.hidden = true                              -- Allows you to hide buffers without closing them.
vim.opt.modeline = true                            -- Enables modeline support (settings from file comments).
vim.opt.tagstack = true                            -- Keeps a stack of tag jumps for navigation.
-- mundo
vim.o.undofile = true                              -- Enables persistent undo.
vim.o.undodir = vim.fn.stdpath('cache') .. '/undo' -- Sets the undo directory.

vim.opt.scrolloff = 10                             -- Minimal number of screen lines to keep above and below the cursor.
vim.opt.signcolumn = 'yes'                         -- Always show the sign column. Ta prevent UI shifts

vim.opt.inccommand = 'split'                       -- Preview substitutions live, as you type!
vim.opt.pumheight = 20                             -- Limit the popup menu to 20 items.

vim.opt.completeopt = 'menu,menuone,noselect'      -- Configure the behavior of the completion system.

vim.schedule(function()
  vim.opt.clipboard = 'unnamedplus' -- Sets default yank/paste to the system clipboard.
end)

vim.opt.updatetime = 100                           -- Reduces delay for swap writes and cursor highlight updates.
vim.opt.timeoutlen = 500                           -- Sets the time in milliseconds that is waited for a key code sequence to complete.

vim.opt.splitkeep = 'screen'                       -- Keeps splits aligned with the screen when resizing.

vim.opt.diffopt = vim.opt.diffopt + 'linematch:60' -- Improves the display of diffs.

vim.opt.shada = [[!,'100,<50,s10,h,%]]             -- Configures session data saving (e.g., marks, command history, and more).



-- highlight whitespace
vim.g.better_whitespace_ctermcolor = 'red'
vim.g.better_whitespace_guicolor = 'red'



--------------------------------------------------------------------------------
-- Highlight groups
--------------------------------------------------------------------------------
--folding highlight
vim.api.nvim_set_hl(0, "BlinkCmpGhostText", { fg = "#585d75", bg = "none" })

vim.api.nvim_set_hl(0, 'Folded', { standout = true, ctermfg = 'LightBlue', ctermbg = 'DarkGrey' })
vim.api.nvim_set_hl(0, 'MatchParen', { ctermbg = 'darkblue', bg = '#a0a0a0', italic = true })

vim.api.nvim_set_hl(0, 'Search', { bg = 'red', })
vim.api.nvim_set_hl(0, 'Normal', { fg = 'wheat', bg = 'black', })
vim.api.nvim_set_hl(0, 'LspInlayHint', { fg = '#74748d', })

--spelling highlight
vim.api.nvim_set_hl(0, 'SpellCap', { fg = '#ffffff', bg = '#7f007f' })
vim.api.nvim_set_hl(0, 'SpellRare', { fg = '#ffffff', bg = '#00007f', underline = true })

vim.api.nvim_set_hl(0, "DapBreakpointNum", {
  fg = "#ff0000",  -- Red foreground for the number
  ctermfg = "red", -- Terminal red foreground
})

vim.api.nvim_set_hl(0, 'SpellBad', {
  reverse = true,
  ctermfg = 'white',
  ctermbg = 'darkred',
  fg = '#ffffff',
  bg = '#7f0000',
  underline = true,
})

vim.api.nvim_set_hl(0, 'SpellLocal', {
  reverse = true,
  ctermfg = 'black',
  ctermbg = 'darkgreen',
  fg = '#ffffff',
  bg = '#7f0000',
  underline = true,
})
