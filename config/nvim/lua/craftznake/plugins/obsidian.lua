if require("craftznake.config.mode").is_zen() then return end

vim.pack.add({ 'https://github.com/obsidian-nvim/obsidian.nvim' })

require("obsidian").setup({
    legacy_commands = false,
    picker = { name = "fzf-lua" },
    workspaces = {
        {
            name = "craftznake",
            path = "~/Knowledge/Craftznake",
        },
        {
            name = "work",
            path = "~/Knowledge/Work",
        },
    },
})
