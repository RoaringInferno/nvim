local lint = require("lint")
require('lint').linters_by_ft = {
    -- lua = {'luac'},
    python = {'ruff'},
    -- sh = {'shellcheck'},
    c = { "cppcheck_c" },
    cpp = { "cppcheck_cpp" },
}

vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost" }, { callback = function() lint.try_lint() end, })
