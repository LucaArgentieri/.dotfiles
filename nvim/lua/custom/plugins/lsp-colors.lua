-- Colori (Tailwind ecc.) via LSP: quadratino colorato invece dello sfondo sulla classe.
-- Usa vim.lsp.document_color integrato in Neovim 0.12, nessun plugin extra.
vim.lsp.document_color.enable(true, nil, { style = '■' })
