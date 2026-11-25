local capabilities = require("cmp_nvim_lsp").default_capabilities()

vim.lsp.config("clangd", {
    cmd = {
        "clangd",
        "--background-index",
        "--clang-tidy",
    },

    capabilities = capabilities,

    filetypes = { "c", "cpp", "objc", "objcpp" },

    root_markers = {
        "compile_commands.json",
        "compile_flags.txt",
        ".git",
    },
})

vim.lsp.enable("clangd")

local lint = require("lint")
local cppcheck = lint.linters.cppcheck
lint.linters.cppcheck_c = vim.tbl_deep_extend("force", {}, cppcheck, {
    args = {
        "--enable=all",
        "--check-level=exhaustive",
        "--language=c",
        "--quiet",
        "--template=gcc",
        "$FILENAME",
    },
})
lint.linters.cppcheck_cpp = vim.tbl_deep_extend("force", {}, cppcheck, {
    args = {
        "--enable=all",
        "--check-level=exhaustive",
        "--language=c++",
        "--quiet",
        "--template=gcc",
        "$FILENAME",
    },
})
