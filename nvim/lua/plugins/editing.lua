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

  -- In-buffer markdown rendering
  {
    'MeanderingProgrammer/render-markdown.nvim',
    ft = 'markdown',
    keys = { { '<leader>tm', '<cmd>RenderMarkdown toggle<cr>', desc = '[T]oggle [M]arkdown render' } },
    opts = {
      file_types = { 'markdown' },
      -- Show raw text on the cursor line (and in insert mode) so editing stays natural
      render_modes = { 'n', 'c', 't' },
      anti_conceal = { enabled = true },
    },
  },
}
