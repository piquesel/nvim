return {
	{
		"williamboman/mason.nvim",
		opts = {
			ui = {
				icons = {
					package_installed = "✓",
					package_pending = "➜",
					package_uninstalled = "✗",
				},
			},
		},
	},

	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "williamboman/mason.nvim" },
		opts = {
			ensure_installed = {
				-- LSP servers (BINAIRES, pas les noms lspconfig)
				"lua-language-server",
				"bash-language-server",
				"pyright",
				"clangd",
				"cmake-language-server",
				"typescript-language-server",
				"svelte-language-server",
				"html-lsp",
				"css-lsp",
				"tailwindcss-language-server",
				"emmet-ls",
				-- Formatters / linters
				"prettier",
				"stylua",
				"isort",
				"black",
				"pylint",
				"eslint_d",
				"clang-format",
				"cmakelang",
				"shfmt",
			},
		},
	},
}
