vim.api.nvim_create_user_command("Clip", function(opts)
    vim.cmd(":normal ggVG\"+y<CR>``")
    print("Copied buffer to system clipboard")
end, { desc = "Copy entire buffer to clipboard." })
vim.keymap.set("n", "<leader>clip", ":Clip<CR>")


local sm = require("plugins/luasnip")
vim.api.nvim_create_user_command("SnipEnable", function(opts) for _, name in ipairs(opts.fargs) do sm.enable(name) end end, { nargs = "+", })
vim.api.nvim_create_user_command("SnipDisable", function(opts) for _, name in ipairs(opts.fargs) do sm.disable(name) end end, { nargs = "+", })
vim.api.nvim_create_user_command("SnipToggle", function(opts) for _, name in ipairs(opts.fargs) do sm.toggle(name) end end, { nargs = "+", })
vim.api.nvim_create_user_command("SnipStatus", function()
    local snippets = sm.list()

    if #snippets == 0 then print("No snippets enabled") return end

    table.sort(snippets)
    print("Enabled snippets:\n" .. table.concat(snippets, "\n"))
end, {})
vim.api.nvim_create_user_command("SnipReload", function()
    local count = sm.reload()
    print(("Reloaded %d snippets"):format(count))
end, {})
vim.api.nvim_create_user_command("SnipHarden", function()
    local ls = require("luasnip")
    local count = 0
    while ls.expand_or_jumpable() or ls.jumpable(-1) do
        ls.unlink_current()
        count = count + 1
    end
    print(("Hardened %d snippets"):format(count))
end, {})
