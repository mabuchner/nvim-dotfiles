return {
    "voldikss/vim-translator",
    keys = {
        { "<leader>t", "<Plug>TranslateW", mode = "n", remap = true, desc = "Translate word in floating window" },
        { "<leader>t", "<Plug>TranslateWV", mode = "v", remap = true, desc = "Translate selection in floating window" },
    },
    init = function()
        vim.g.translator_target_lang = "en"
        vim.g.translator_default_engines = { "google" }
        vim.g.translator_window_max_width = 0.8
        vim.g.translator_window_max_height = 0.8
    end,
}
