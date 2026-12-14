-- Leader must be set before plugins are loaded
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = true

vim.o.number = true
vim.o.mouse = 'a'
vim.o.showmode = false -- already in the status line
vim.schedule(function() vim.o.clipboard = 'unnamedplus' end) -- scheduled: it can slow startup
vim.o.breakindent = true
vim.o.undofile = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.signcolumn = 'yes'
vim.o.updatetime = 250
vim.o.timeoutlen = 300
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
vim.o.inccommand = 'split'
vim.o.cursorline = true
vim.o.scrolloff = 10
vim.o.scrolloffpad = 1 -- scrolloff rispettato anche a fine file
vim.o.winborder = 'rounded'
vim.o.confirm = true

-- Niente scroll orizzontale: le righe lunghe vanno a capo sulle parole
vim.o.wrap = true
vim.o.linebreak = true

-- Indentazione come prettier (2 spazi); .editorconfig la sovrascrive per progetto
vim.o.expandtab = true
vim.o.shiftwidth = 2
vim.o.tabstop = 2
vim.o.softtabstop = 2
vim.o.smartindent = true
