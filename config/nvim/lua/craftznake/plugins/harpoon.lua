vim.pack.add({
    'https://github.com/nvim-lua/plenary.nvim',
    { src = 'https://github.com/ThePrimeagen/harpoon', version = 'harpoon2' },
})

local harpoon = require("harpoon")
local jump = require("craftznake.util.jump")
harpoon:setup()

-- harpoon's default select is `nvim_set_current_buf`, which skips the
-- jumplist, so <C-o> would not walk back through harpoon jumps. Push the mark
-- first (only when there is a file to go to, to avoid dead jumplist entries).
local function select(index)
    if not harpoon:list():get(index) then return end
    jump.push()
    harpoon:list():select(index)
end

vim.keymap.set("n", "<leader>A", function() harpoon:list():prepend() end)
vim.keymap.set("n", "<leader>a", function() harpoon:list():add() end)
vim.keymap.set("n", "<c-e>", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)
vim.keymap.set("n", "<leader>1", function() select(1) end)
vim.keymap.set("n", "<leader>2", function() select(2) end)
vim.keymap.set("n", "<leader>3", function() select(3) end)
vim.keymap.set("n", "<leader>4", function() select(4) end)
vim.keymap.set("n", "<leader>r1", function() harpoon:list():replace_at(1) end)
vim.keymap.set("n", "<leader>r2", function() harpoon:list():replace_at(2) end)
vim.keymap.set("n", "<leader>r3", function() harpoon:list():replace_at(3) end)
vim.keymap.set("n", "<leader>r4", function() harpoon:list():replace_at(4) end)
