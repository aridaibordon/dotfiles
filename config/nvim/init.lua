require("config.keymaps")
require("config.lazy")

-- Visual settings
vim.cmd.colorscheme("tokyonight-moon") -- Select color scheme
vim.opt.termguicolors = true -- Enable 24-bit colors

-- Basic settings
vim.opt.number = true -- Line numbers
vim.opt.cursorline = true -- Highlight current line
vim.opt.cursorlineopt = "number" -- Only highlight line numbers
vim.opt.clipboard = "unnamedplus" -- Connect Vim to system clipboard
vim.opt.shortmess:append("I") -- Skip the intro message

vim.api.nvim_create_autocmd("TermOpen", {
	pattern = "*",
	callback = function()
		vim.opt_local.number = false
		vim.opt_local.relativenumber = false
	end,
}) -- Remove line number in terminal buffer

-- Scrolling
vim.opt.scrolloff = 10 -- Keep 10 lines above/below cursor
vim.opt.sidescrolloff = 8 -- Keep 8 columns left/right of cursor
vim.opt.mousescroll = "ver:1,hor:2" -- Custom mouse scrolling

-- Indentation
vim.opt.tabstop = 2 -- Tab width
vim.opt.shiftwidth = 2 -- Indent width
vim.opt.softtabstop = 2 -- Soft tab stop
vim.opt.expandtab = true -- Use spaces instead of tabs
vim.opt.smartindent = true -- Smart auto-indenting
vim.opt.autoindent = true -- Copy indent from current line

-- Text wrapping
vim.opt.wrap = false -- Don't wrap lines by default
vim.opt.linebreak = true -- Break lines at work boundaries
vim.opt.breakindent = true -- Indent wrapped lines
vim.opt.breakindentopt = { "shift:2" } -- Set indentation options

-- Spell checking
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "markdown", "tex" },
	callback = function()
		vim.opt_local.spell = true
		vim.opt_local.spelllang = { "en_us", "es" }
	end,
}) -- Automatically activate spell checking in md and tex files

-- Cursor style
vim.opt.guicursor = "i:ver10" -- Select cursor style

-- Search settings
vim.opt.ignorecase = true -- Case insensitive search
vim.opt.smartcase = true -- Case sensitive if uppercase in search
vim.opt.incsearch = true -- Show matches as you type

-- Neovim initialization
vim.cmd("Neotree show") -- Show Neo tree explorer
