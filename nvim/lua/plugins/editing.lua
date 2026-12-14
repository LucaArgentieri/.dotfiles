return {
  -- Auto close/rename HTML/JSX tags
  {
    'windwp/nvim-ts-autotag',
    event = { 'BufReadPre', 'BufNewFile' },
    opts = {
      opts = {
        enable_close = true, -- <div> -> <div></div>
        enable_rename = true, -- rinomina il tag di chiusura insieme a quello di apertura
        enable_close_on_slash = false,
      },
    },
  },
}
