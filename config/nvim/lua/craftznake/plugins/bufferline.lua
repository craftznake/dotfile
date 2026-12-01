if require("craftznake.config.mode").is_zen() then return end

vim.pack.add({ 'https://github.com/akinsho/bufferline.nvim' })

require("bufferline").setup({
    options = {
        mode = "tabs",
        always_show_bufferline = false,
        show_buffer_icons = false,
        show_close_icon = false,
        show_buffer_close_icons = false,
        indicator = {
            icon = "▎",
            style = "underline",
        },
    },
})

vim.keymap.set("n", "]b", "<Cmd>BufferLineCycleNext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "[b", "<Cmd>BufferLineCyclePrev<CR>", { desc = "Prev buffer" })
