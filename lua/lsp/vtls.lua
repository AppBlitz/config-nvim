-- Get the global pnpm node_modules directory
local pnpm_root = vim.fn.systemlist("pnpm root -g")[1]

-- Get Vue language server path
local vue_language_server_path = pnpm_root .. "/@vue/language-server"

-- Vue TypeScript plugin
local vue_plugin = {
	name = "@vue/typescript-plugin",
	location = vue_language_server_path,
	languages = { "vue" },
	configNamespace = "typescript",
}

-- Configure vtsls
vim.lsp.config("vtsls", {
	settings = {
		vtsls = {
			tsserver = {
				globalPlugins = {
					vue_plugin,
				},
			},
		},
	},
	filetypes = {
		"javascript",
		"javascriptreact",
		"typescript",
		"typescriptreact",
		"vue",
	},
})

-- Enable language servers
vim.lsp.enable("vtsls")
vim.lsp.enable("vue_ls")
