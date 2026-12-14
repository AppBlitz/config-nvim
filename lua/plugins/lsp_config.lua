return {
	"neovim/nvim-lspconfig",
	config= function()
		vim.lsp.config('rust_analyzer', {
  settings = {
    ['rust-analyzer'] = {
      diagnostics = {
        enable =true;
      }
    }
  }
})

  vim.lsp.config('gopls', {
    settings = {
      gopls = {
        semanticTokens = false
      }
    }
  })
vim.lsp.enable({'rust_analyzer','gopls'})

	end
}
