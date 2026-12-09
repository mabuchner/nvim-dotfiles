return {
	{
		"mason-org/mason-lspconfig.nvim",
		event = "VeryLazy",
		opts = {},
		dependencies = {
			{
				"mason-org/mason.nvim",
				lazy = true,
				cmd = {
					"Mason",
					"MasonInstall",
					"MasonUninstall",
					"MasonUninstallAll",
					"MasonLog",
					"MasonUpdate",
				},
				opts = {},
			},
			"neovim/nvim-lspconfig",
		},
	},
}
