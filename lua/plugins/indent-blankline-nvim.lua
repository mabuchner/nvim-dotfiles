-- Indentation guides
return {
	"lukas-reineke/indent-blankline.nvim",
	main = "ibl",
	opts = {
		indent = {
			char = "┆",
		},
		exclude = {
			filetypes = { "markdown" },
		},
	},
}
