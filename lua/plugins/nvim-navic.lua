-- Component showing the current code context using LSP
return {
    {
        "SmiteshP/nvim-navic",
        lazy = true,
        config = function()
            local navic = require("nvim-navic")
            navic.setup()

            local function attach(client, bufnr)
                if client and client.server_capabilities.documentSymbolProvider then
                    navic.attach(client, bufnr)
                end
            end

            vim.api.nvim_create_autocmd("LspAttach", {
                group = vim.api.nvim_create_augroup("nvim-navic-attach", { clear = true }),
                callback = function(event)
                    local client = vim.lsp.get_client_by_id(event.data.client_id)
                    attach(client, event.buf)
                end,
            })

            for _, client in ipairs(vim.lsp.get_clients()) do
                for bufnr in pairs(client.attached_buffers or {}) do
                    attach(client, bufnr)
                end
            end
        end,
    },
}
