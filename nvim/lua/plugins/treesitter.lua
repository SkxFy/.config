return {

    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    build = ":TSUpdate",
    config = function()
        local parser_config = require("nvim-treesitter.parsers").get_parser_configs()
        parser_config.blood = {
            install_info = {
                url = "https://github.com/anomalyco/tree-sitter-blood",
                branch = "main",
                files = { "src/parser.c", "src/scanner.c" },
                generate_requires_npm = false,
                requires_generate_from_grammar = false,
            },
            filetype = "blood",
        }
        require("nvim-treesitter.configs").setup({
            ensure_installed = {
                "c",
                "cpp",
                "lua",
                "java",
                "markdown",
                "markdown_inline",
                "vim",
                "vimdoc",
                "javascript",
                "typescript",
                "tsx",
                "vue",
                "html",
                "css",
                "yaml",
                "xml",
                "json",
                "bash",
                "jsonc",
                "cmake",
                "dockerfile",
                "toml",
                "go",
                "gomod",
                "gosum",
                "gowork",
                "blood",
            },

            highlight = {
                enable = true,
            },

            indent = {
                enable = true,
            },

            auto_install = false,
        })
        vim.api.nvim_create_autocmd("FileType", {
            pattern = "blood",
            callback = function()
                vim.treesitter.start()
                vim.wo[0][0].foldmethod = "expr"
                vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
                vim.wo[0][0].foldlevel = 99
            end,
        })
    end,
}
