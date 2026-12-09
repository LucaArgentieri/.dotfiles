return {
  {
    'stevearc/conform.nvim',
    event = 'BufWritePre',
    keys = {
      { '<leader>f', function() require('conform').format { async = true } end, mode = { 'n', 'v' }, desc = '[F]ormat buffer' },
    },
    opts = {
      notify_on_error = false,
      format_on_save = function(bufnr)
        local enabled_filetypes = {
          lua = true,
          javascript = true,
          javascriptreact = true,
          typescript = true,
          typescriptreact = true,
          vue = true,
          css = true,
          html = true,
          json = true,
        }
        if enabled_filetypes[vim.bo[bufnr].filetype] then return { timeout_ms = 2000 } end
      end,
      -- Use external formatters if configured below, otherwise use LSP formatting
      default_format_opts = { lsp_format = 'fallback' },
      formatters_by_ft = {
        lua = { 'stylua' },
        -- prettier prima, poi i fix di eslint (eslint_d solo se il progetto ha una config eslint).
        javascript = { 'prettier', 'eslint_d' },
        javascriptreact = { 'prettier', 'eslint_d' },
        typescript = { 'prettier', 'eslint_d' },
        typescriptreact = { 'prettier', 'eslint_d' },
        vue = { 'prettier', 'eslint_d' },
        css = { 'prettier' },
        html = { 'prettier' },
        json = { 'prettier' },
      },
    },
  },
}
