--------------------------------------------------------------------------------
-- Core Settings
--------------------------------------------------------------------------------
vim.loader.enable()
vim.g.mapleader = " "
-- loaded_perl_provider = 0
vim.g.loaded_perl_provider = 0

--------------------------------------------------------------------------------
-- UI Settings
--------------------------------------------------------------------------------
-- Colors and appearance
if vim.fn.has('termguicolors') then
  vim.opt.termguicolors = true
end

vim.o.showmode = false      -- Don't show the current mode in the command line (statusline handles this)
vim.o.showcmd = true        -- Shows (partial) command in status line
vim.o.ruler = true          -- Show the line and column numbers of the cursor
vim.o.number = true         -- Displays line numbers
vim.o.relativenumber = true -- Displays relative line numbers for easier navigation
vim.o.signcolumn = 'yes:1'  -- Always show the sign column to prevent UI shifts
vim.o.numberwidth = 3       -- Number column width
-- vim.o.statuscolumn = '%l %s' -- Status column format
vim.o.laststatus = 2        -- Always show the status line (0: never, 1: ≥2 windows, 2: always, 3: always and ONLY last window)
vim.o.scrolloff = 10        -- Minimal number of screen lines to keep above and below the cursor
vim.o.so = 5                -- Cursor can't get closer than 5 lines to end of screen
vim.o.pumheight = 20        -- Limit the popup menu to 20 items
vim.o.showmatch = true      -- Show matching brackets

-- Fill characters for UI elements
vim.opt.fillchars = { -- Specifies characters used for various UI elements.
  fold = " ", -- Placeholder character for folds.
  foldopen = "", -- Icon to indicate an open fold.
  foldclose = "", -- Icon to indicate a closed fold.
  foldsep = " ", -- Separator between fold markers.
  diff = "╱", -- Character for the diff view.
  eob = " ", -- Placeholder for empty lines at the end of the buffer.
}

-- Whitespace highlighting
vim.g.better_whitespace_ctermcolor = 'red'
vim.g.better_whitespace_guicolor = 'red'

--------------------------------------------------------------------------------
-- Editor Behavior
--------------------------------------------------------------------------------
-- Text editing
vim.o.encoding = 'utf-8'   -- Sets the default character encoding to UTF-8
vim.o.textwidth = 120      -- Wraps text at 120 characters
vim.o.backspace =
'indent,eol,start'         -- Allows backspacing over indentation, line breaks, and the start of insert
vim.o.inccommand = 'split' -- Preview substitutions live, as you type!

-- Indentation
vim.o.smartindent = true -- Enables smart indentation for new lines
vim.o.autoindent = true  -- Copies indentation from the current line when starting a new one
vim.o.tabstop = 2        -- Number of spaces a tab counts for
vim.o.shiftwidth = 2     -- Number of spaces for each step of autoindent
vim.o.expandtab = true   -- Use spaces instead of tabs

-- Search
vim.o.hlsearch = true  -- Highlights all search matches
vim.o.incsearch = true -- Highlights matches as you type during a search
vim.o.smartcase = true -- Makes searches case-sensitive if uppercase letters are used

-- Mouse and clipboard
vim.o.mouse = 'a' -- Enables mouse support
vim.schedule(function()
  vim.o.clipboard =
  'unnamed,unnamedplus' -- Sets default yank/paste to the system clipboard (both * and + registers)
end)

-- Spell checking
vim.o.spell = true              -- Enables spell checking
vim.opt.spelllang = { 'en_us' } -- Sets the spell checking language to American English

-- Window behavior
vim.o.splitkeep = 'screen' -- Keeps splits aligned with the screen when resizing
vim.o.hidden = true        -- Allows you to hide buffers without closing them

-- Timing
vim.o.updatetime = 100 -- Reduces delay for swap writes and cursor highlight updates
vim.o.timeoutlen = 500 -- Sets the time in milliseconds waited for a key code sequence to complete

-- History and session
vim.o.history = 10000                  -- Store 10000 lines in the history
vim.opt.shada = [[!,'100,<50,s10,h,%]] -- Configures session data saving (marks, command history, etc.)
vim.o.autowrite = true                 -- Automatically saves the file before certain commands like `:next`

--------------------------------------------------------------------------------
-- File Handling
--------------------------------------------------------------------------------
vim.o.swapfile = false                             -- Disables swap files
vim.o.backup = false                               -- Disables creation of backup files
vim.o.modeline = true                              -- Enables modeline support (settings from file comments)
vim.o.undofile = true                              -- Enables persistent undo
vim.o.undodir = vim.fn.stdpath('cache') .. '/undo' -- Sets the undo directory

--------------------------------------------------------------------------------
-- Folding Settings
--------------------------------------------------------------------------------
vim.o.foldlevel = 99      -- Sets the initial fold level (expanded by default for ufo provider)
vim.o.foldlevelstart = 99 -- Defines the fold level when a buffer is opened
vim.o.foldcolumn = '1'    -- Enables a column to show fold markers
vim.o.foldminlines = 10   -- Minimum number of lines for a fold to be worth showing in the UI

--------------------------------------------------------------------------------
-- Completion and LSP Settings
--------------------------------------------------------------------------------
vim.o.completeopt = 'menu,menuone,noselect' -- Configure the behavior of the completion system
vim.o.tagstack = true                       -- Keeps a stack of tag jumps for navigation
vim.o.tabpagemax = 30                       -- Sets the maximum number of tab pages allowed

-- Diff options
vim.opt.diffopt = vim.opt.diffopt + 'linematch:60' -- Improves the display of diffs

--------------------------------------------------------------------------------
-- Highlight Groups
--------------------------------------------------------------------------------
-- Snacks Highlights
vim.api.nvim_set_hl(0, 'FloatBorder', { fg = '#45475A', bg = 'NONE' })
vim.api.nvim_set_hl(0, 'SnacksPickerTitle', { bg = '#7aa2f7', fg = '#1f2335' })
vim.api.nvim_set_hl(0, 'SnacksPickerPreview', { bg = '#1a1b26' })
vim.api.nvim_set_hl(0, 'SnacksPickerList', { bg = '#1a1b26' })
vim.api.nvim_set_hl(0, 'SnacksPickerListTitle', { bg = '#9ece6a', fg = '#1f2335' })
vim.api.nvim_set_hl(0, 'SnacksPickerInputTitle', { bg = '#f7768e', fg = '#1f2335' })
vim.api.nvim_set_hl(0, 'SnacksPickerInputBorder', { bg = '#1a1b26', fg = '#45475a' })
vim.api.nvim_set_hl(0, 'SnacksPickerInputSearch', { bg = '#f7768e', fg = '#1f2335' })
vim.api.nvim_set_hl(0, 'SnacksPickerInput', { bg = '#1a1b26' })
-- Folding highlights
vim.api.nvim_set_hl(0, "BlinkCmpGhostText", { fg = "#585d75", bg = "none" })
vim.api.nvim_set_hl(0, 'Folded', { standout = true, ctermfg = 'LightBlue', ctermbg = 'DarkGrey' })

-- General UI highlights
vim.api.nvim_set_hl(0, 'MatchParen', { ctermbg = 'darkblue', bg = '#a0a0a0', italic = true })
vim.api.nvim_set_hl(0, 'Search', { bg = 'red', })
vim.api.nvim_set_hl(0, 'Normal', { fg = 'wheat', bg = 'black', })

-- LSP highlights
vim.api.nvim_set_hl(0, 'LspInlayHint', { fg = '#74748d', })

-- Spelling highlights
vim.api.nvim_set_hl(0, 'SpellCap', { fg = '#ffffff', bg = '#7f007f' })
vim.api.nvim_set_hl(0, 'SpellRare', { fg = '#ffffff', bg = '#00007f', underline = true })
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

-- Debug highlights
vim.api.nvim_set_hl(0, "DapBreakpointNum", {
  fg = "#ff0000",  -- Red foreground for the number
  ctermfg = "red", -- Terminal red foreground
})
