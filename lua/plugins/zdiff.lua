-- Git diff viewer
local function git(dir, args)
    local argv = { "git", "-C", dir }
    vim.list_extend(argv, args)

    local result = vim.system(argv, { text = true }):wait()
    if result.code ~= 0 then
        return nil
    end

    local stdout = vim.trim(result.stdout or "")
    if stdout == "" then
        return nil
    end

    return stdout
end

local fallback_refs = {
    { full = "refs/heads/main", name = "main" },
    { full = "refs/heads/master", name = "master" },
    { full = "refs/remotes/origin/main", name = "origin/main" },
    { full = "refs/remotes/origin/master", name = "origin/master" },
}

local function default_branch(root)
    local origin_head = git(root, { "symbolic-ref", "--quiet", "refs/remotes/origin/HEAD" })
    if origin_head then
        local local_branch = origin_head:match("^refs/remotes/origin/(.+)$")
        if local_branch and git(root, { "rev-parse", "--verify", "--quiet", "refs/heads/" .. local_branch .. "^{commit}" }) then
            return local_branch
        end
        if git(root, { "rev-parse", "--verify", "--quiet", origin_head .. "^{commit}" }) then
            return origin_head:gsub("^refs/remotes/", "")
        end
    end

    for _, ref in ipairs(fallback_refs) do
        if git(root, { "rev-parse", "--verify", "--quiet", ref.full .. "^{commit}" }) then
            return ref.name
        end
    end

    return nil
end

local function open_default_branch(root)
    local dir = root or git(vim.fn.getcwd(), { "rev-parse", "--show-toplevel" })
    if not dir then
        vim.notify("[zdiff] Not in a Git repository", vim.log.levels.ERROR)
        return
    end

    local branch = default_branch(dir)
    if not branch then
        vim.notify("[zdiff] Could not determine default branch", vim.log.levels.ERROR)
        return
    end

    require("zdiff").open(branch)
end

return {
    "martindur/zdiff.nvim",
    cmd = "Zdiff",
    keys = {
        { "<leader>zd", "<cmd>Zdiff<cr>", desc = "Zdiff (uncommitted)" },
        { "<leader>zD", function() open_default_branch() end, desc = "Zdiff (vs default branch)" },
    },
    config = function()
        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("zdiff-keymaps", { clear = true }),
            pattern = "zdiff",
            callback = function(event)
                local opts = { buffer = event.buf, silent = true }

                vim.keymap.set("n", "<CR>", "<cmd>ZdiffOpen<cr>", opts)
                vim.keymap.set("n", "<Tab>", "<cmd>ZdiffToggle<cr>", opts)
                vim.keymap.set("n", "R", "<cmd>ZdiffRefresh<cr>", opts)
                vim.keymap.set("n", "q", "<cmd>bdelete<cr>", opts)

                vim.keymap.set("n", "m", function()
                    if vim.b.zdiff and vim.b.zdiff.base == "" then
                        open_default_branch(vim.b.zdiff.root)
                    else
                        vim.cmd("Zdiff")
                    end
                end, opts)
            end,
        })
    end,
}
