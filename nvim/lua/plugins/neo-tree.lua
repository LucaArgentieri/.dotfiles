require('neo-tree').setup {
  filesystem = {
    filtered_items = {
      visible = true, -- mostra sempre gli item nascosti
      hide_dotfiles = false,
      hide_gitignored = false,
    },
    window = { mappings = { ['\\'] = 'close_window' } },
  },
}

vim.keymap.set('n', '\\', '<Cmd>Neotree reveal<CR>', { desc = 'NeoTree reveal', silent = true })
