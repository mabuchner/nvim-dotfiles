-- Specify offset encoding for clangd to avoid conflicts with null-ls
return {
	capabilities = { offsetEncoding = { "utf-8" } },
}
