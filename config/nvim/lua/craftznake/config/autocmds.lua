-- Autocommands that are not owned by a single plugin. Per-plugin autocommands
-- stay in their plugin module; per-filetype settings live in after/ftplugin/.
local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

local CraftznakeGroup = augroup("Craftznake", { clear = false })
local YankGroup = augroup("HighlightYank", {})

-- Auto highlight next occur of yanked word
autocmd({ "TextYankPost" }, {
    group = YankGroup,
    pattern = "*",
    callback = function()
        vim.hl.on_yank({
            higroup = "IncSearch",
            timeout = 40,
        })
    end,
})

autocmd("FileType", {
    group = CraftznakeGroup,
    pattern = "markdown",
    callback = function(ev)
        -- LSP documentation floats (hover, signature help, diagnostics) open a
        -- markdown buffer in a float. Lift their bg so they stay readable as an
        -- overlay now that NormalFloat matches the editor bg (theme.lua).
        local win = vim.fn.bufwinid(ev.buf)
        if win == -1 or vim.api.nvim_win_get_config(win).relative == "" then return end
        vim.wo[win].winhighlight = table.concat({
            "Normal:HoverFloat",
            "NormalFloat:HoverFloat",
            "FloatBorder:HoverBorder",
            "FloatTitle:HoverFloat",
        }, ",")
    end,
})

autocmd("LspAttach", {
    group = CraftznakeGroup,
    callback = function(ev)
        local map = function(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = ev.buf, desc = desc, silent = true })
        end
        map("n", "gd", vim.lsp.buf.definition, "[G]oto [D]efinition")
        map("n", "gr", vim.lsp.buf.references, "[G]oto [R]eferences")
        map("n", "gi", vim.lsp.buf.implementation, "[G]oto [I]mplementation")
        map("n", "gc", vim.lsp.buf.code_action, "[G]oto [C]ode action")
        map("n", "K", vim.lsp.buf.hover, "Hover Documentation")
        map("i", "<c-k>", vim.lsp.buf.signature_help, "Signature Help")
        map("n", "<leader>vrn", vim.lsp.buf.rename, "[R]e[n]ame")
        map("n", "gl", vim.diagnostic.open_float, "Show Diagnostic")
        map("n", "[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, "Previous Diagnostic")
        map("n", "]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, "Next Diagnostic")
    end,
})
