return {
  {
    'nvim-neo-tree/neo-tree.nvim',
    version = '*',
    cmd = 'Neotree',
    dependencies = { 'nvim-lua/plenary.nvim', 'nvim-tree/nvim-web-devicons', 'MunifTanjim/nui.nvim' },
    keys = { { '\\', '<Cmd>Neotree reveal<CR>', desc = 'NeoTree reveal', silent = true } },
    opts = {
      filesystem = {
        filtered_items = {
          visible = true, -- mostra sempre gli item nascosti
          hide_dotfiles = false,
          hide_gitignored = false,
        },
        window = { mappings = { ['\\'] = 'close_window' } },
      },
    },
  },
}
