return {
    {
        "neovim/nvim-lspconfig",
        config = function()
            vim.lsp.config("blood", {
                cmd = { "blood", "lsp" },
                filetypes = { "blood" },
                root_dir = function(bufnr, on_dir)
                    local name = vim.api.nvim_buf_get_name(bufnr)
                    local root = vim.fs.root(name, "workspace.blood")
                        or vim.fs.root(name, "package.blood")
                        or vim.fs.root(name, ".git")
                    if root then
                        on_dir(root)
                    end
                end,
            })

            vim.lsp.enable({
                "clangd",
                "lua_ls",
                "marksman",
                "jdtls",
                "ts_ls",
                "vue_ls",
                "yamlls",
                "lemminx",
                "bashls",
                "jsonls",
                "html",
                "cssls",
                "gopls",
                "blood",
            })

            vim.diagnostic.config({
                virtual_text = true,
                severity_sort = true,
                float = {
                    border = "rounded",
                },
            })
        end,
    },
}
