local builtin = function(name, opts)
  return function() require('telescope.builtin')[name](opts) end
end

require('telescope').setup {
  extensions = { ['ui-select'] = { require('telescope.themes').get_dropdown() } },
}
pcall(require('telescope').load_extension, 'fzf')
pcall(require('telescope').load_extension, 'ui-select')

local function map(lhs, rhs, desc, mode) vim.keymap.set(mode or 'n', lhs, rhs, { desc = desc }) end

map('<leader>sh', builtin 'help_tags', '[S]earch [H]elp')
map('<leader>sk', builtin 'keymaps', '[S]earch [K]eymaps')
map('<leader>sf', builtin 'find_files', '[S]earch [F]iles')
map('<leader>ss', builtin 'builtin', '[S]earch [S]elect Telescope')
map('<leader>sw', builtin 'grep_string', '[S]earch current [W]ord', { 'n', 'v' })
map('<leader>sg', builtin 'live_grep', '[S]earch by [G]rep')
map('<leader>sd', builtin 'diagnostics', '[S]earch [D]iagnostics')
map('<leader>sr', builtin 'resume', '[S]earch [R]esume')
map('<leader>s.', builtin 'oldfiles', '[S]earch Recent Files ("." for repeat)')
map('<leader>sc', builtin 'commands', '[S]earch [C]ommands')
map('<leader><leader>', builtin 'buffers', '[ ] Find existing buffers')
map(
  '<leader>/',
  function() require('telescope.builtin').current_buffer_fuzzy_find(require('telescope.themes').get_dropdown { winblend = 10, previewer = false }) end,
  '[/] Fuzzily search in current buffer'
)
map('<leader>s/', builtin('live_grep', { grep_open_files = true, prompt_title = 'Live Grep in Open Files' }), '[S]earch [/] in Open Files')
map('<leader>sn', function() require('telescope.builtin').find_files { cwd = vim.fn.stdpath 'config', follow = true } end, '[S]earch [N]eovim files')
