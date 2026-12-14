vim.api.nvim_create_user_command("Clip", function(opts)
    vim.cmd(":normal ggVG\"+y<CR>``")
    print("Copied buffer to system clipboard")
end, { desc = "Copy entire buffer to clipboard." })
vim.keymap.set("n", "<leader>clip", ":Clip<CR>")


local sm = require("plugins/luasnip")
vim.api.nvim_create_user_command("SnipEnable", function(opts) for _, name in ipairs(opts.fargs) do sm.enable(name, true) end end, { nargs = "+", })
vim.api.nvim_create_user_command("SnipDisable", function(opts) for _, name in ipairs(opts.fargs) do sm.disable(name, true) end end, { nargs = "+", })
vim.api.nvim_create_user_command("SnipToggle", function(opts) for _, name in ipairs(opts.fargs) do sm.toggle(name, true) end end, { nargs = "+", })
vim.api.nvim_create_user_command("SnipReload", function() sm.reload(true) end, {})
vim.api.nvim_create_user_command("SnipStatus", function()
    local packs = sm.status()

    if #packs == 0 then print("No snippet packs enabled") return end

    table.sort(packs)
    print("Enabled snippet packs:\n" .. table.concat(packs, "\n"))
end, {})
vim.api.nvim_create_user_command("SnipHarden", function()
    local ls = require("luasnip")
    local count = 0
    while ls.expand_or_jumpable() or ls.jumpable(-1) do
        ls.unlink_current()
        count = count + 1
    end
    print(("Hardened %d snippet packs"):format(count))
end, {})
vim.api.nvim_create_user_command("SnipList", function()
    local snippets = sm.list()
    local lines = {
        "Active Snippets (q to close)",
        string.rep("─", 60),
        "",
    }
    local fmtstring = "%-24s %-16s %-24s : %s"
    table.insert(lines, string.format(fmtstring:gsub("[%[%]:]", " "),
        "Trigger",
        "Pack",
        "Name",
        "Description"
    ))

    for _, item in ipairs(snippets) do
        table.insert(lines, string.format(fmtstring,
            item.trigger or "",
            string.format("[%s]", item.pack or ""),
            item.name or "",
            table.concat(item.description or {}, " ")
        ))
    end

    local buf = vim.api.nvim_create_buf(false, true)

    vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)

    vim.bo[buf].buftype = "nofile"
    vim.bo[buf].bufhidden = "wipe"
    vim.bo[buf].swapfile = false
    vim.bo[buf].modifiable = false
    vim.bo[buf].filetype = "text"

    local width = math.floor(vim.o.columns * 0.7)
    local height = math.floor(vim.o.lines * 0.7)

    local win = vim.api.nvim_open_win(buf, true, {
        relative = "editor",
        width = width,
        height = height,
        row = math.floor((vim.o.lines - height) / 2),
        col = math.floor((vim.o.columns - width) / 2),
        style = "minimal",
        border = "rounded",
    })

    vim.keymap.set("n", "q", "<cmd>close<cr>", {
        buffer = buf,
        silent = true,
    })

    return buf, win
end, {})
