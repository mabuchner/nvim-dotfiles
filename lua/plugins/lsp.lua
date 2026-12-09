return {
	{
		"j-hui/fidget.nvim",
		event = "LspAttach",
		version = "*", -- alternatively, pin this to a specific version, e.g., "1.6.1"
		opts = {},
	},
	{
		"neovim/nvim-lspconfig",
		lazy = true,
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
		},
	},
	{
		"ray-x/lsp_signature.nvim",
		event = "LspAttach",
		opts = {
			bind = true, -- This is mandatory, otherwise border config won't get registered.
			handler_opts = {
				border = "rounded",
			},
		},
	},
	{
		"hrsh7th/cmp-nvim-lsp",
		lazy = true,
		config = function()
			vim.lsp.config("*", {
				capabilities = require("cmp_nvim_lsp").default_capabilities(),
			})
		end,
	},
}
