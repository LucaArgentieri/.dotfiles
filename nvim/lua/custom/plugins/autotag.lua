-- Auto close/rename HTML/JSX tags: https://github.com/windwp/nvim-ts-autotag
vim.pack.add { 'https://github.com/windwp/nvim-ts-autotag' }

require('nvim-ts-autotag').setup {
  opts = {
    enable_close = true, -- chiude automaticamente il tag: <div> -> <div></div>
    enable_rename = true, -- rinomina il tag di chiusura insieme a quello di apertura
    enable_close_on_slash = false,
  },
}
