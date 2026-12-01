vim.pack.add({ 'https://github.com/ibhagwan/fzf-lua' })

local theme = require("craftznake.config.theme")
local actions = require("fzf-lua.actions")

-- Bottom pane, full width, no border
require("fzf-lua").setup({
    winopts = {
        height = 0.4,
        width = 1,
        row = 1,
        col = 1,
        border = "none",
        backdrop = false,
        preview = {
            layout = "flex",
            flip_columns = 120,
            horizontal = "right:55%",
            vertical = "down:45%",
            border = "none",
        },
    },
    fzf_opts = {
        ["--layout"] = "reverse-list", -- we keep the input line at the bottom
        ["--pointer"] = ">",
        ["--marker"] = "*",
    },
    -- <C-q> sends every current candidate to the quickfix list and opens it.
    actions = {
        files = {
            [1] = true,
            ["ctrl-q"] = { fn = actions.file_sel_to_qf, prefix = "select-all" },
        },
    },
    files = {
        previewer = false,
        fd_opts = "--color=never --type f --type l --exclude .git --exclude .jj "
            .. "--exclude vendor --exclude node_modules --exclude target",
    },
    grep = {
        rg_opts = "--column --line-number --no-heading --color=always --smart-case --max-columns=4096 "
            .. "--glob '!vendor/**' --glob '!node_modules/**' --glob '!target/**' -e",
    },
})

--these pin the picker to our same palette
local function apply_highlights()
    local p = theme.palette()
    local hl = vim.api.nvim_set_hl
    hl(0, "FzfLuaNormal", { bg = "none" })
    hl(0, "FzfLuaBorder", { fg = p.dim, bg = "none" })
    hl(0, "FzfLuaTitle", { fg = p.dim, bg = "none" })
    hl(0, "FzfLuaPreviewNormal", { bg = "none" })
    hl(0, "FzfLuaPreviewBorder", { fg = p.dim, bg = "none" })
    hl(0, "FzfLuaPreviewTitle", { fg = p.dim, bg = "none" })
    hl(0, "FzfLuaCursor", { fg = p.fg, bg = p.visual_bg, bold = true })
    hl(0, "FzfLuaCursorLine", { fg = p.fg, bg = p.visual_bg })
    hl(0, "FzfLuaSearch", { fg = p.accent, bold = true })
    hl(0, "FzfLuaFzfNormal", { fg = p.fg, bg = "none" })
    hl(0, "FzfLuaFzfCursorLine", { fg = p.fg, bg = p.visual_bg })
    hl(0, "FzfLuaFzfMatch", { fg = p.accent, bold = true })
    hl(0, "FzfLuaFzfBorder", { fg = p.dim, bg = "none" })
    hl(0, "FzfLuaFzfHeader", { fg = p.dim, bg = "none" })
    hl(0, "FzfLuaFzfInfo", { fg = p.dim, bg = "none" })
    hl(0, "FzfLuaFzfPointer", { fg = p.accent, bg = "none", bold = true })
    hl(0, "FzfLuaFzfMarker", { fg = p.accent, bg = "none" })
    hl(0, "FzfLuaFzfSpinner", { fg = p.accent, bg = "none" })
    hl(0, "FzfLuaFzfPrompt", { fg = p.accent, bg = "none", bold = true })
    hl(0, "FzfLuaFzfQuery", { fg = p.accent, bg = "none" })
end

apply_highlights()
theme.register("fzf", apply_highlights)

local fzf = require("fzf-lua")

vim.keymap.set("n", ";f", fzf.files, { desc = "Open [F]iles list" })
vim.keymap.set("n", ";r", fzf.live_grep, { desc = "Open [R]egex" })
vim.keymap.set("n", ";b", fzf.buffers, { desc = "Open [B]uffers list" })
vim.keymap.set("n", ";d", function() fzf.diagnostics() end, { desc = "Open [D]iagnostics (buffer)" })
vim.keymap.set("n", ";D", function() fzf.diagnostics({ diag_all = true }) end, { desc = "Open [D]iagnostics (all)" })
vim.keymap.set("n", ";;", fzf.resume, { desc = "Resume Last Search" })
