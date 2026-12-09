return {
  {
    'lewis6991/gitsigns.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    opts = {
      signs = {
        add = { text = '+' },
        change = { text = '~' },
        delete = { text = '_' },
        topdelete = { text = '‾' },
        changedelete = { text = '~' },
      },
      on_attach = function(bufnr)
        local gs = require 'gitsigns'
        local function map(mode, lhs, rhs, desc) vim.keymap.set(mode, lhs, rhs, { desc = desc, buf = bufnr }) end

        map('n', ']c', function()
          if vim.wo.diff then
            vim.cmd.normal { ']c', bang = true }
          else
            gs.nav_hunk 'next'
          end
        end, 'Jump to next git [c]hange')
        map('n', '[c', function()
          if vim.wo.diff then
            vim.cmd.normal { '[c', bang = true }
          else
            gs.nav_hunk 'prev'
          end
        end, 'Jump to previous git [c]hange')

        map('v', '<leader>hs', function() gs.stage_hunk { vim.fn.line '.', vim.fn.line 'v' } end, 'git [s]tage hunk')
        map('v', '<leader>hr', function() gs.reset_hunk { vim.fn.line '.', vim.fn.line 'v' } end, 'git [r]eset hunk')
        map('n', '<leader>hs', gs.stage_hunk, 'git [s]tage hunk')
        map('n', '<leader>hr', gs.reset_hunk, 'git [r]eset hunk')
        map('n', '<leader>hS', gs.stage_buffer, 'git [S]tage buffer')
        map('n', '<leader>hR', gs.reset_buffer, 'git [R]eset buffer')
        map('n', '<leader>hp', gs.preview_hunk, 'git [p]review hunk')
        map('n', '<leader>hi', gs.preview_hunk_inline, 'git preview hunk [i]nline')
        map('n', '<leader>hb', function() gs.blame_line { full = true } end, 'git [b]lame line')
        map('n', '<leader>hd', gs.diffthis, 'git [d]iff against index')
        map('n', '<leader>hD', function() gs.diffthis '~' end, 'git [D]iff against last commit')
        map('n', '<leader>hQ', function() gs.setqflist 'all' end, 'git hunk [Q]uickfix list (all files in repo)')
        map('n', '<leader>hq', gs.setqflist, 'git hunk [q]uickfix list (all changes in this file)')
        map('n', '<leader>tb', gs.toggle_current_line_blame, '[T]oggle git show [b]lame line')
        map('n', '<leader>tw', gs.toggle_word_diff, '[T]oggle git intra-line [w]ord diff')
        map({ 'o', 'x' }, 'ih', gs.select_hunk, 'text object [i]nside [h]unk')
      end,
    },
  },

  {
    'folke/which-key.nvim',
    event = 'VeryLazy',
    opts = {
      delay = 0,
      icons = { mappings = vim.g.have_nerd_font },
      spec = {
        { '<leader>s', group = '[S]earch', mode = { 'n', 'v' } },
        { '<leader>t', group = '[T]oggle' },
        { '<leader>h', group = 'Git [H]unk', mode = { 'n', 'v' } },
        { 'gr', group = 'LSP Actions', mode = { 'n' } },
      },
    },
  },

  {
    'projekt0n/github-nvim-theme',
    lazy = false,
    priority = 1000, -- load before everything else
    config = function()
      require('github-theme').setup {
        specs = {
          -- Stesso sfondo di Ghostty/Rex (#1c2128)
          github_dark_dimmed = { bg0 = '#1c2128', bg1 = '#1c2128' },
        },
        options = { styles = { comments = 'NONE' } },
      }
      vim.cmd.colorscheme 'github_dark_dimmed'
    end,
  },

  {
    'nvim-mini/mini.nvim',
    lazy = false,
    config = function()
      if vim.g.have_nerd_font then
        require('mini.icons').setup()
        MiniIcons.mock_nvim_web_devicons() -- for plugins that require `nvim-web-devicons`
      end

      require('mini.ai').setup {
        -- Avoid conflicts with the built-in incremental selection mappings on Neovim>=0.12
        mappings = { around_next = 'aa', inside_next = 'ii' },
        n_lines = 500,
      }
      require('mini.surround').setup()

      local statusline = require 'mini.statusline'
      statusline.setup { use_icons = vim.g.have_nerd_font }
      ---@diagnostic disable-next-line: duplicate-set-field
      statusline.section_location = function() return '%2l:%-2v' end
    end,
  },
}
