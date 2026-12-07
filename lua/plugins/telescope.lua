local config = function()
    local telescope = require("telescope")

    telescope.setup({
        defaults = {
            file_ignore_patterns = { "^bin/main/", "^bin/test/", "%.class$", "node_modules/" },
            -- path_display = { "smart" },
            wrap_results = true,
        },
        extensions = {
            fzf = {
                fuzzy = true,                   -- false will only do exact matching
                override_generic_sorter = true, -- override the generic sorter
                override_file_sorter = true,    -- override the file sorter
                case_mode = "smart_case",       -- or "ignore_case" or "respect_case"
                -- the default case_mode is "smart_case"
            },
        },
    })

    telescope.load_extension("fzf")
    telescope.load_extension("live_grep_args")
    pcall(telescope.load_extension, "notify")
end

return {
    {
        "nvim-telescope/telescope.nvim",
        cmd = "Telescope",
        keys = {
            { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
            { "<leader>fg", "<cmd>Telescope live_grep_args<cr>", desc = "Live grep (args)" },
            {
                "<leader>fg",
                function()
                    require("telescope-live-grep-args.shortcuts").grep_visual_selection()
                end,
                mode = "v",
                desc = "Live grep visual selection",
            },
            { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Find buffers" },
            { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help tags" },
            { "<leader>f*", "<cmd>Telescope grep_string<cr>", desc = "Grep string under cursor" },
            { "<leader>fk", function() require("telescope.builtin").keymaps() end, desc = "Keymaps" },
            { "<leader>fs", function() require("telescope.builtin").lsp_document_symbols() end, desc = "Document symbols" },
        },
        config = config,
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons",
            "nvim-telescope/telescope-live-grep-args.nvim",
            { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
        },
    },
}
