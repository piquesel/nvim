vim.api.nvim_create_autocmd("BufWritePre", {
  callback = function(args)
    -- Formate le buffer courant avant écriture
    vim.lsp.buf.format({
      bufnr = args.buf,
      timeout_ms = 2000,
    })
  end,
})

