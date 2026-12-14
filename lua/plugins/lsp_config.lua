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
  vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        runtime = {
                            version = "LuaJIT",
                        },

                        diagnostics = {
                            globals = {
                                "vim",
                            },
                        },

                        workspace = {
                            checkThirdParty = false,
                            library = {
                                vim.env.VIMRUNTIME,
                            },
                        },

                        telemetry = {
                            enable = false,
                        },
                    },
                },
            })
vim.lsp.enable({'rust_analyzer','gopls','lua_ls'})

	end
}
