-- List for diagnostics
return {
    {
        "folke/trouble.nvim",
        cmd = "Trouble",
        opts = {
            auto_preview = false, -- Do not directly jump to location of diagnostics
        },
        keys = {
            { "<leader>xx", "<cmd>Trouble<cr>", desc = "Trouble" },
            { "<leader>xw", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics (Trouble)" },
            { "<leader>xd", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer Diagnostics (Trouble)" },
            { "<leader>xl", "<cmd>Trouble loclist toggle<cr>", desc = "Location List (Trouble)" },
            { "<leader>xq", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix List (Trouble)" },
            { "gR", "<cmd>Trouble lsp_references toggle<cr>", desc = "LSP References (Trouble)" },
        },
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },
    },
}
