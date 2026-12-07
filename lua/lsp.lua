-- Rounded borders for floating windows (LSP hover, signature help, diagnostics, etc.)
vim.o.winborder = "rounded"

-- Full diagnostic detail on demand via <space>e (vim.diagnostic.open_float)
vim.diagnostic.config({
	virtual_text = {
		prefix = "●",
	},
})

-- Diagnostic keymaps (global); [d / ]d are built-in defaults in Neovim 0.11+
vim.keymap.set("n", "<space>e", vim.diagnostic.open_float, { noremap = true, silent = true })
vim.keymap.set("n", "<space>q", vim.diagnostic.setloclist, { noremap = true, silent = true })

vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
	callback = function(event)
		local bufnr = event.buf

		-- Enable completion triggered by <c-x><c-o>
		vim.bo[bufnr].omnifunc = "v:lua.vim.lsp.omnifunc"

		local buf = { buffer = bufnr, noremap = true, silent = true }

		-- See `:help vim.lsp.*` for documentation on any of the below functions
		vim.keymap.set("n", "gD", vim.lsp.buf.declaration, buf)
		vim.keymap.set("n", "gd", vim.lsp.buf.definition, buf)
		vim.keymap.set("n", "gi", vim.lsp.buf.implementation, buf)
		vim.keymap.set("n", "<C-k>", vim.lsp.buf.signature_help, buf)
		vim.keymap.set("n", "<space>wa", vim.lsp.buf.add_workspace_folder, buf)
		vim.keymap.set("n", "<space>wr", vim.lsp.buf.remove_workspace_folder, buf)
		vim.keymap.set("n", "<space>wl", function()
			print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
		end, buf)
		vim.keymap.set("n", "<space>D", vim.lsp.buf.type_definition, buf)
		vim.keymap.set("n", "<space>rn", vim.lsp.buf.rename, buf)
		vim.keymap.set({ "v", "n" }, "<space>ca", vim.lsp.buf.code_action, buf)
		vim.keymap.set("n", "gr", vim.lsp.buf.references, buf)
		vim.keymap.set({ "v", "n" }, "<space>f", function()
			vim.lsp.buf.format({
				async = true,
				filter = function(client)
					return client.name ~= "gopls" -- Use gofmt / gofumpt for formatting
				end,
			})
		end, buf)
	end,
})
