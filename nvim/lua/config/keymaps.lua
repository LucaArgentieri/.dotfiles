vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })
vim.keymap.set('n', 'gl', function()
  vim.diagnostic.open_float { focus = true, scope = 'line' }
end, { desc = 'Mostra diagnostica completa' })
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- Split navigation
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- Disabilita lo scroll orizzontale col trackpad/mouse
for _, key in ipairs { '<ScrollWheelLeft>', '<ScrollWheelRight>', '<S-ScrollWheelUp>', '<S-ScrollWheelDown>' } do
  vim.keymap.set({ 'n', 'v', 'i' }, key, '<Nop>')
end
