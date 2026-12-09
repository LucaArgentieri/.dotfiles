---@type table<string, vim.lsp.Config>
local servers = {
  -- Frontend
  html = {},
  emmet_language_server = {},
  -- TypeScript/JavaScript. Vue "hybrid mode": vtsls loads the Vue TS plugin so vue_ls works on .vue files
  vtsls = {
    filetypes = { 'vue', 'javascript', 'javascriptreact', 'typescript', 'typescriptreact' },
    settings = {
      vtsls = {
        tsserver = {
          globalPlugins = {
            {
              name = '@vue/typescript-plugin',
              location = vim.fn.stdpath 'data' .. '/mason/packages/vue-language-server/node_modules/@vue/language-server',
              languages = { 'vue' },
              configNamespace = 'typescript',
            },
          },
        },
      },
      typescript = { suggest = { completeFunctionCalls = true } },
      javascript = { suggest = { completeFunctionCalls = true } },
    },
  },
  cssls = {},
  tailwindcss = {},
  eslint = {},
  vue_ls = {},
  shopify_theme_ls = {},

  stylua = {}, -- Used to format Lua code

  lua_ls = {
    on_init = function(client)
      client.server_capabilities.documentFormattingProvider = false -- formatting is done by stylua

      if client.workspace_folders then
        local path = client.workspace_folders[1].name
        if path ~= vim.fn.stdpath 'config' and (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc')) then return end
      end

      local current_settings = client.config.settings --[[@as lspconfig.settings.lua_ls]]
      client.config.settings.Lua = vim.tbl_deep_extend('force', current_settings.Lua, {
        runtime = { version = 'LuaJIT', path = { 'lua/?.lua', 'lua/?/init.lua' } },
        workspace = {
          checkThirdParty = false,
          library = vim.api.nvim_get_runtime_file('', true),
        },
      })
    end,
    ---@type lspconfig.settings.lua_ls
    settings = { Lua = { format = { enable = false } } },
  },
}

-- Keymaps set when an LSP attaches to a buffer
local function on_attach(event)
  local function map(keys, func, desc, mode) vim.keymap.set(mode or 'n', keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc }) end
  local function telescope(name)
    return function() require('telescope.builtin')[name]() end
  end

  map('grn', vim.lsp.buf.rename, '[R]e[n]ame')
  map('gra', vim.lsp.buf.code_action, '[G]oto Code [A]ction', { 'n', 'x' })
  map('grD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')
  map('grr', telescope 'lsp_references', '[G]oto [R]eferences')
  map('gri', telescope 'lsp_implementations', '[G]oto [I]mplementation')
  map('grd', telescope 'lsp_definitions', '[G]oto [D]efinition')
  map('grt', telescope 'lsp_type_definitions', '[G]oto [T]ype Definition')
  map('gO', telescope 'lsp_document_symbols', 'Open Document Symbols')
  map('gW', telescope 'lsp_dynamic_workspace_symbols', 'Open Workspace Symbols')

  local client = vim.lsp.get_client_by_id(event.data.client_id)

  -- Highlight references of the word under the cursor while it rests there
  if client and client:supports_method('textDocument/documentHighlight', event.buf) then
    local group = vim.api.nvim_create_augroup('lsp-highlight', { clear = false })
    vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, { buffer = event.buf, group = group, callback = vim.lsp.buf.document_highlight })
    vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, { buffer = event.buf, group = group, callback = vim.lsp.buf.clear_references })
    vim.api.nvim_create_autocmd('LspDetach', {
      group = vim.api.nvim_create_augroup('lsp-detach', { clear = true }),
      callback = function(event2)
        vim.lsp.buf.clear_references()
        vim.api.nvim_clear_autocmds { group = 'lsp-highlight', buffer = event2.buf }
      end,
    })
  end

  if client and client:supports_method('textDocument/inlayHint', event.buf) then
    map('<leader>th', function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf }) end, '[T]oggle Inlay [H]ints')
  end
end

return {
  {
    'neovim/nvim-lspconfig',
    event = { 'BufReadPre', 'BufNewFile' },
    dependencies = {
      'mason-org/mason.nvim',
      'mason-org/mason-lspconfig.nvim',
      'WhoIsSethDaniel/mason-tool-installer.nvim',
      'saghen/blink.cmp', -- loaded first so LSP clients get its capabilities
    },
    config = function()
      vim.api.nvim_create_autocmd('LspAttach', { group = vim.api.nvim_create_augroup('lsp-attach', { clear = true }), callback = on_attach })

      -- Colori (Tailwind ecc.) via LSP: quadratino colorato invece dello sfondo sulla classe
      vim.lsp.document_color.enable(true, nil, { style = '■' })

      for name, server in pairs(servers) do
        vim.lsp.config(name, server)
        vim.lsp.enable(name)
      end
    end,
  },

  { 'mason-org/mason.nvim', cmd = 'Mason', opts = {} },

  -- Translates between nvim-lspconfig server names and mason package names
  { 'mason-org/mason-lspconfig.nvim', lazy = true, opts = { automatic_enable = false } },

  {
    'WhoIsSethDaniel/mason-tool-installer.nvim',
    lazy = true,
    config = function()
      local ensure_installed = vim.tbl_keys(servers)
      vim.list_extend(ensure_installed, { 'prettier', 'eslint_d' })
      require('mason-tool-installer').setup { ensure_installed = ensure_installed }
      -- The plugin only auto-runs on VimEnter, which has already happened when it is lazy-loaded
      require('mason-tool-installer').run_on_start()
    end,
  },

  { 'j-hui/fidget.nvim', event = 'LspAttach', opts = {} },
}
