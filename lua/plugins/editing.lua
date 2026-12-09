return {
    -- Modifications of surroundings
    {
        "tpope/vim-surround",
        event = "VeryLazy",
    },

    -- Allow plugins to repeat last action with .
    {
        "tpope/vim-repeat",
        event = "VeryLazy",
    },

    -- Asynchronous Make
    {
        "tpope/vim-dispatch",
        cmd = { "Make", "Dispatch", "Focus", "Start", "Copen", "AbortDispatch" },
    },

    -- Mappings for complimentary pairs
    {
        "tpope/vim-unimpaired",
        event = "VeryLazy",
    },
}
