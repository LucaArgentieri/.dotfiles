-- In-buffer markdown rendering: https://github.com/MeanderingProgrammer/render-markdown.nvim
vim.pack.add { 'https://github.com/MeanderingProgrammer/render-markdown.nvim' }

require('render-markdown').setup {
  file_types = { 'markdown' },
  -- Show raw text on the cursor line (and in insert mode) so editing stays natural
  render_modes = { 'n', 'c', 't' },
  anti_conceal = { enabled = true },
}

vim.keymap.set('n', '<leader>tm', '<cmd>RenderMarkdown toggle<cr>', { desc = '[T]oggle [M]arkdown render' })
