local capabilities = require("cmp_nvim_lsp").default_capabilities()

vim.lsp.config("basedpyright", {
    capabilities = capabilities,

    settings = {
        basedpyright = {
            analysis = {
                typeCheckingMode = "standard",
                autoSearchPaths = true,
                diagnosticMode = "openFilesOnly",
                useLibraryCodeForTypes = true,
            },
        },
    },
})

vim.lsp.enable("basedpyright")


local lint = require("lint")
lint.linters.ruff.args = {
    "check",
    "--output-format",
    "json",
    "--stdin-filename",
    "$FILENAME",
    "-",
}
