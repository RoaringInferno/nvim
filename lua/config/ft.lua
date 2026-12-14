vim.filetype.add({
    extension={
        h='c', c='c',
        hpp='cpp', cpp='cpp',
        lua='lua',
        py='python',
        sh='bash',
    }
})

vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("LuaSnipFiletype", {
        clear = true,
    }),
    callback = function(args)
        local name = "ft/" .. args.match
        require("plugins/luasnip").enable(name)
    end,
})
