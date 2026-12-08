-- Code review comments and diff annotations
return {
    "smnatale/remark.nvim",
    cmd = {
        "RemarkStart",
        "RemarkClear",
        "RemarkComment",
        "RemarkComments",
        "RemarkEdit",
        "RemarkDelete",
        "RemarkDone",
        "RemarkView",
        "RemarkExport",
    },
    keys = {
        { "<leader>rc", "<cmd>RemarkComment<cr>", mode = { "n", "x" }, desc = "Remark comment" },
        { "<leader>rf", "<cmd>RemarkComment!<cr>", desc = "Remark file comment" },
        { "<leader>rd", "<cmd>RemarkDone<cr>", desc = "Remark done (copy review)" },
    },
    opts = {},
}
