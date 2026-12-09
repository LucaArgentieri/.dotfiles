return {
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false, -- the main branch does not support lazy-loading
    build = ':TSUpdate',
    config = function()
      local ts = require 'nvim-treesitter'
      ts.install { 'bash', 'c', 'diff', 'html', 'lua', 'luadoc', 'markdown', 'markdown_inline', 'query', 'vim', 'vimdoc' }

      local function attach(buf, language)
        if not vim.api.nvim_buf_is_valid(buf) then return end
        if not vim.treesitter.language.add(language) then return end
        vim.treesitter.start(buf, language)
        -- Treesitter indentation, when the language has an indent query
        if vim.treesitter.query.get(language, 'indents') ~= nil then vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()" end
      end

      local available = ts.get_available()
      vim.api.nvim_create_autocmd('FileType', {
        callback = function(args)
          local buf, language = args.buf, vim.treesitter.language.get_lang(args.match)
          if not language then return end

          if vim.tbl_contains(ts.get_installed 'parsers', language) then
            attach(buf, language)
          elseif vim.tbl_contains(available, language) then
            -- Auto-install the parser, then enable it
            ts.install(language):await(function() attach(buf, language) end)
          else
            attach(buf, language)
          end
        end,
      })
    end,
  },
}
