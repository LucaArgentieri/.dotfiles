local function builtin(name, opts)
  return function() require('telescope.builtin')[name](opts) end
end

return {
  {
    'nvim-telescope/telescope.nvim',
    cmd = 'Telescope',
    dependencies = {
      'nvim-lua/plenary.nvim',
      'nvim-telescope/telescope-ui-select.nvim',
      { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make', cond = function() return vim.fn.executable 'make' == 1 end },
    },
    keys = {
      { '<leader>sh', builtin 'help_tags', desc = '[S]earch [H]elp' },
      { '<leader>sk', builtin 'keymaps', desc = '[S]earch [K]eymaps' },
      { '<leader>sf', builtin 'find_files', desc = '[S]earch [F]iles' },
      { '<leader>ss', builtin 'builtin', desc = '[S]earch [S]elect Telescope' },
      { '<leader>sw', builtin 'grep_string', mode = { 'n', 'v' }, desc = '[S]earch current [W]ord' },
      { '<leader>sg', builtin 'live_grep', desc = '[S]earch by [G]rep' },
      { '<leader>sd', builtin 'diagnostics', desc = '[S]earch [D]iagnostics' },
      { '<leader>sr', builtin 'resume', desc = '[S]earch [R]esume' },
      { '<leader>s.', builtin 'oldfiles', desc = '[S]earch Recent Files ("." for repeat)' },
      { '<leader>sc', builtin 'commands', desc = '[S]earch [C]ommands' },
      { '<leader><leader>', builtin 'buffers', desc = '[ ] Find existing buffers' },
      {
        '<leader>/',
        function()
          require('telescope.builtin').current_buffer_fuzzy_find(require('telescope.themes').get_dropdown { winblend = 10, previewer = false })
        end,
        desc = '[/] Fuzzily search in current buffer',
      },
      { '<leader>s/', builtin('live_grep', { grep_open_files = true, prompt_title = 'Live Grep in Open Files' }), desc = '[S]earch [/] in Open Files' },
      { '<leader>sn', function() require('telescope.builtin').find_files { cwd = vim.fn.stdpath 'config', follow = true } end, desc = '[S]earch [N]eovim files' },
    },
    config = function()
      require('telescope').setup {
        extensions = { ['ui-select'] = { require('telescope.themes').get_dropdown() } },
      }
      pcall(require('telescope').load_extension, 'fzf')
      pcall(require('telescope').load_extension, 'ui-select')
    end,
  },
}
