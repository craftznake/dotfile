local specs = {
    -- foundation: colourscheme and which-key first
    "themes",
    "whichkey",
    -- UI: statusline, tabline, treesitter, navigation
    "bufferline",
    "editor",
    "harpoon",
    "lualine",
    "navigator",
    "oil",
    "transparent",
    "treesitter",
    -- editing: LSP, formatting, search, git
    "conform",
    "diff",
    "fzf",
    "lsp",
    "noice",
    "nvim-lint",
    "undotree",
    "vcs",
    "wakatime",
    'obsidian',
}

for _, name in ipairs(specs) do
    require("craftznake.plugins." .. name)
end
