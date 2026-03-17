--------------------------------------------------------------------------------
-- Core Settings (Global variables - set early for maximum effectiveness)
--------------------------------------------------------------------------------
-- Note: vim.loader.enable() is already called in init.lua
vim.g.mapleader = ' '
vim.g.loaded_perl_provider = 0
vim.g.loaded_python3_provider = 0 -- Disable unused providers for faster startup
vim.g.loaded_ruby_provider = 0
vim.g.loaded_node_provider = 0
vim.g.better_whitespace_ctermcolor = 'red'
vim.g.better_whitespace_guicolor = 'red'

--------------------------------------------------------------------------------
-- All Vim Options (Batched for maximum performance)
--------------------------------------------------------------------------------
-- Single batch operation for all vim options - much faster than individual calls
local all_opts = {
  -- UI Settings
  termguicolors = vim.fn.has('termguicolors') == 1,
  showmode = false, -- Don't show mode in command line (statusline handles this)
  showcmd = true, -- Show partial command in status line
  number = true, -- Line numbers
  relativenumber = true, -- Relative line numbers for easier navigation
  signcolumn = 'yes:1', -- Always show sign column to prevent UI shifts
  numberwidth = 3, -- Number column width
  laststatus = 2, -- Always show status line
  scrolloff = 10, -- Lines to keep above/below cursor
  pumheight = 20, -- Limit popup menu items
  showmatch = true, -- Show matching brackets


  -- Editor Behavior
  encoding = 'utf-8',
  textwidth = 120,
  backspace = 'indent,eol,start',
  inccommand = 'split', -- Live preview of substitutions

  -- Indentation
  smartindent = true,
  autoindent = true,
  tabstop = 2,
  shiftwidth = 2,
  expandtab = true,

  -- Search
  hlsearch = true, -- Highlight search matches
  incsearch = true, -- Incremental search
  smartcase = true, -- Case-sensitive if uppercase used
  ignorecase = true, -- Required for smartcase to work properly

  -- Mouse and clipboard
  mouse = 'a',
  clipboard = 'unnamed,unnamedplus',

  -- Spell checking
  spell = true,

  -- Window behavior
  splitkeep = 'screen',
  hidden = true, -- Allow hidden buffers
  splitbelow = true, -- Open horizontal splits below
  splitright = true, -- Open vertical splits to right

  -- Performance timing
  updatetime = 100, -- Faster cursor highlight updates
  timeoutlen = 500, -- Key sequence timeout
  ttimeoutlen = 10, -- Faster key code timeout

  -- History and session
  history = 10000,
  autowrite = true, -- Auto-save before certain commands

  -- File handling
  swapfile = false, -- Disable swap files
  backup = false, -- Disable backup files
  writebackup = false, -- No backup during write
  modeline = true, -- Enable modelines
  undofile = true, -- Persistent undo

  -- Folding
  foldlevel = 99, -- Start with folds open
  foldlevelstart = 99,
  foldcolumn = '1',
  foldminlines = 10,

  -- Completion and LSP
  completeopt = 'menu,menuone,noselect',
  tagstack = true,
  tabpagemax = 30,

  -- Performance optimizations
  lazyredraw = true, -- Don't redraw during macros
  ttyfast = true, -- Faster terminal connection
  regexpengine = 1, -- Use old regexp engine (often faster)
  synmaxcol = 200, -- Limit syntax highlighting to 200 columns for performance
}

-- Apply all options in one batch for maximum performance
for option, value in pairs(all_opts) do
  vim.opt[option] = value
end

-- Special options that need different handling (done after main batch)
vim.opt.spelllang = { 'en_us' }
vim.opt.shada = [[!,'100,<50,s10,h,%]]
vim.opt.undodir = vim.fn.stdpath('cache') .. '/undo'
vim.opt.winborder = 'rounded'
vim.opt.diffopt = 'internal,filler,closeoff,indent-heuristic,linematch:60,algorithm:histogram'
vim.opt.fillchars = {
  fold = ' ',
  foldopen = '',
  foldclose = '',
  foldsep = ' ',
  diff = '╱',
  eob = ' ',
}
--------------------------------------------------------------------------------
-- Highlight Groups (Batched for better performance)
--------------------------------------------------------------------------------
local highlights = {
  -- Snacks Highlights
  FloatBorder = { fg = '#45475A', bg = 'NONE' },
  SnacksPickerTitle = { bg = '#7aa2f7', fg = '#1f2335' },
  SnacksPickerPreview = { bg = '#1a1b26' },
  SnacksPickerList = { bg = '#1a1b26' },
  SnacksPickerListTitle = { bg = '#9ece6a', fg = '#1f2335' },
  SnacksPickerInputTitle = { bg = '#f7768e', fg = '#1f2335' },
  SnacksPickerInputBorder = { bg = '#1a1b26', fg = '#45475a' },
  SnacksPickerInputSearch = { bg = '#f7768e', fg = '#1f2335' },
  SnacksPickerInput = { bg = '#1a1b26' },

  -- Completion and folding
  BlinkCmpGhostText = { fg = '#585d75', bg = 'none' },
  Folded = { standout = true, ctermfg = 'LightBlue', ctermbg = 'DarkGrey' },

  -- General UI
  MatchParen = { ctermbg = 'darkblue', bg = '#a0a0a0', italic = true },
  Search = { bg = 'red' },
  Normal = { fg = 'wheat', bg = 'black' },

  -- LSP
  LspInlayHint = { fg = '#74748d' },

  -- Spelling
  SpellCap = { fg = '#ffffff', bg = '#7f007f' },
  SpellRare = { fg = '#ffffff', bg = '#00007f', underline = true },
  SpellBad = { reverse = true, ctermfg = 'white', ctermbg = 'darkred', fg = '#ffffff', bg = '#7f0000', underline = true },
  SpellLocal = { reverse = true, ctermfg = 'black', ctermbg = 'darkgreen', fg = '#ffffff', bg = '#7f0000', underline = true },

  -- Debug
  DapBreakpointNum = { fg = '#ff0000', ctermfg = 'red' },

  -- Diagnostic line numbers
  LspDiagnosticsLineNrError = { bg = '#51202A', fg = '#FF0000', bold = true },
  LspDiagnosticsLineNrWarning = { bg = '#51412A', fg = '#FFA500', bold = true },
  LspDiagnosticsLineNrInformation = { bg = '#1E535D', fg = '#00FFFF', bold = true },
  LspDiagnosticsLineNrHint = { bg = '#1E205D', fg = '#0000FF', bold = true },
}

-- Apply all highlights in batch for better performance
for group, opts in pairs(highlights) do
  vim.api.nvim_set_hl(0, group, opts)
end

--------------------------------------------------------------------------------
-- Diagnostic Configuration (Optimized)
--------------------------------------------------------------------------------
local diagnostic_icons = {
  ERROR = '',
  WARN = '',
  HINT = '',
  INFO = '',
}

vim.diagnostic.config({
  severity_sort = true,
  virtual_lines = false,
  virtual_text = false,
  signs = {
    text = diagnostic_icons,
    numhl = {
      [vim.diagnostic.severity.ERROR] = 'LspDiagnosticsLineNrError',
      [vim.diagnostic.severity.WARN] = 'LspDiagnosticsLineNrWarning',
      [vim.diagnostic.severity.HINT] = 'LspDiagnosticsLineNrHint',
      [vim.diagnostic.severity.INFO] = 'LspDiagnosticsLineNrInformation',
    },
  },
  underline = true,
  update_in_insert = false,
})
