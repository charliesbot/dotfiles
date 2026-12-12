-- Minimal Neovim config (Neovim 0.12+): core options, keymaps, and Catppuccin.

vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.g.have_nerd_font = true

-- Options
vim.o.number = true
vim.o.mouse = 'a'
vim.o.breakindent = true
vim.o.undofile = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.signcolumn = 'yes'
vim.o.updatetime = 250
vim.o.timeoutlen = 500
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.cursorline = true
vim.o.scrolloff = 10
vim.o.confirm = true
vim.o.inccommand = 'split'
vim.o.winborder = 'rounded'

vim.schedule(function()
  vim.o.clipboard = 'unnamedplus'
end)

vim.o.expandtab = true
vim.o.shiftwidth = 2
vim.o.tabstop = 2
vim.o.softtabstop = 2

-- Keymaps
local map = vim.keymap.set

map('n', '<Esc>', '<cmd>nohlsearch<CR>')

map('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })
map('n', '<leader>n', function()
  vim.diagnostic.jump { count = 1, float = true }
end, { desc = 'Go to [N]ext diagnostic' })
map('n', '<leader>m', function()
  vim.diagnostic.jump { count = -1, float = true }
end, { desc = 'Go to previous ([M]) diagnostic' })

map('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
map('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })

map('n', '<leader>v', '<cmd>vsplit<CR>', { desc = 'Vertical split current buffer' })
map('n', '<leader>V', '<cmd>vnew<CR>', { desc = 'Vertical split with new buffer' })

map('n', '<C-k>', ':move .-2<CR>==', { desc = 'Move line up', silent = true })
map('n', '<C-j>', ':move .+1<CR>==', { desc = 'Move line down', silent = true })
map('v', '<C-k>', ":move '<-2<CR>gv=gv", { desc = 'Move selection up', silent = true })
map('v', '<C-j>', ":move '>+1<CR>gv=gv", { desc = 'Move selection down', silent = true })

map('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- Highlight yanked text briefly
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking text',
  group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- Theme (native Neovim 0.12 plugin manager)
vim.pack.add({
  { src = 'https://github.com/catppuccin/nvim', name = 'catppuccin' },
}, { confirm = false, load = true })
vim.cmd.colorscheme 'catppuccin-mocha'
