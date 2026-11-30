vim.pack.add({ 'https://github.com/folke/which-key.nvim' })

require("which-key").setup({
    preset = "classic",
    spec = {
        {
            mode = { "n", "v" },
            { "<leader>m", group = "make" },
            { "<leader>r", group = "restart" },
            { "<leader>v", group = "view" },
            { "<leader>z", group = "zen" },
            { "<leader>t", group = "toggle" },
        },
        {
            mode = { "n", "v" },
            { "<leader><tab>", group = "tabs" },
            { "<leader>u",     group = "ui" },
            { "<leader>x",     group = "diagnostics/quickfix" },
            { "[",             group = "prev" },
            { "]",             group = "next" },
            { "g",             group = "goto" },
            { "gs",            group = "surround" },
        },
    },
})
