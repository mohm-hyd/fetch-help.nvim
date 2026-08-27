vim.opt.runtimepath:prepend(vim.fn.getcwd())

vim.pack.add({
    { src = "https://github.com/nvim-treesitter/nvim-treesitter" },
})

vim.keymap.set("i", "jj", "<Esc>")

require("nvim-treesitter").setup({
    ensure_installed = { "lua", "rst", "markdown", "html" },
    highlight = { enable = true },
    indent = { enable = true },
})

require("fetch-help").setup({
    --output_dir = "./doc",
    sources = {
        rtd = {
            name = "readthedocs",
            fetcher = "github",
            repo = "readthedocs/readthedocs.org",
            branch = "main",
            doc_path = "docs/user",
            format = "rst",
            extension = ".rst",
        },
        hump = {

            name = "hump",
            fetcher = "github",
            description = "LÖVE Helper Utilities for Massive Progression",
            repo = "vrld/hump",
            branch = "master",
            doc_path = "docs",
            default_lang = "lua",
            format = "rst",
            extension = ".rst",
        },

        moses = {
            name = "moses",
            fetcher = "github",
            repo = "Yonaba/Moses",
            branch = "master",
            doc_path = "doc",
            default_lang = "lua",
            format = "markdown",
            extension = ".md",
        },

        love = {
            name = "love",
            fetcher = "mediawiki",
            project_url = "https://love2d.org",
            endpoint = "/w/index.php",
            format = "html",
        },

        arch = {
            name = "archlinux",
            fetcher = "mediawiki",
            project_url = "https://wiki.archlinux.org",
            endpoint = "/api.php",
            default_lang = "bash",
            format = "mediawiki",
        }

    },
})
