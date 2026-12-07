-- Component showing the current code context using LSP
return {
    {
        "SmiteshP/nvim-navic",
        config = function()
            local navic = require("nvim-navic")
            navic.setup()

            vim.api.nvim_create_autocmd("LspAttach", {
                group = vim.api.nvim_create_augroup("nvim-navic-attach", { clear = true }),
                callback = function(event)
                    local client = vim.lsp.get_client_by_id(event.data.client_id)
                    if client and client.server_capabilities.documentSymbolProvider then
                        navic.attach(client, event.buf)
                    end
                end,
            })
        end,
        dependencies = {
            "neovim/nvim-lspconfig",
        },
    },
}
