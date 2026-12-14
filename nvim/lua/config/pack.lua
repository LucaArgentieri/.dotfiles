-- Plugin manager: built-in vim.pack (Neovim 0.12+). Lockfile: nvim-pack-lock.json
-- Update plugins: :packupdate   Remove: :packdel {name}   Restart afterwards: :restart (or ZR)

-- Build steps. Must be defined BEFORE vim.pack.add()
vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local name, kind, path = ev.data.spec.name, ev.data.kind, ev.data.path
    if kind ~= 'install' and kind ~= 'update' then return end

    local function make(args)
      vim.system(args, { cwd = path }, function(res)
        if res.code ~= 0 then vim.schedule(function() vim.notify(name .. ' build failed:\n' .. (res.stderr or ''), vim.log.levels.ERROR) end) end
      end)
    end

    if name == 'telescope-fzf-native.nvim' and vim.fn.executable 'make' == 1 then
      make { 'make' }
    elseif name == 'LuaSnip' and vim.fn.executable 'make' == 1 then
      make { 'make', 'install_jsregexp' }
    elseif name == 'nvim-treesitter' then
      if not ev.data.active then vim.cmd.packadd 'nvim-treesitter' end
      vim.cmd 'TSUpdate'
    end
  end,
})

local gh = function(repo) return 'https://github.com/' .. repo end

vim.pack.add({
  -- UI
  gh 'projekt0n/github-nvim-theme',
  gh 'nvim-mini/mini.nvim',
  gh 'folke/which-key.nvim',
  gh 'lewis6991/gitsigns.nvim',
  gh 'nvim-tree/nvim-web-devicons',
  gh 'MunifTanjim/nui.nvim',
  gh 'nvim-lua/plenary.nvim',

  -- Files / search
  { src = gh 'nvim-neo-tree/neo-tree.nvim', version = vim.version.range '*' },
  gh 'nvim-telescope/telescope.nvim',
  gh 'nvim-telescope/telescope-ui-select.nvim',
  gh 'nvim-telescope/telescope-fzf-native.nvim',

  -- Completion / snippets
  { src = gh 'saghen/blink.cmp', version = vim.version.range '1.*' },
  { src = gh 'L3MON4D3/LuaSnip', version = vim.version.range '2.*' },
  gh 'rafamadriz/friendly-snippets',

  -- LSP / formatting
  gh 'neovim/nvim-lspconfig',
  gh 'mason-org/mason.nvim',
  gh 'mason-org/mason-lspconfig.nvim',
  gh 'WhoIsSethDaniel/mason-tool-installer.nvim',
  gh 'j-hui/fidget.nvim',
  gh 'stevearc/conform.nvim',

  -- Syntax
  { src = gh 'nvim-treesitter/nvim-treesitter', version = 'main' },
  gh 'windwp/nvim-ts-autotag',
}, { confirm = false })

-- Each file in lua/plugins/ configures its plugins (order matters)
for _, mod in ipairs { 'ui', 'completion', 'lsp', 'formatting', 'telescope', 'neo-tree', 'treesitter', 'editing' } do
  require('plugins.' .. mod)
end
