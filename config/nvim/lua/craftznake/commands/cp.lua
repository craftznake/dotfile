-- :CpAbsPath / :CpRelPath copy the current file path.
--
-- :CpAddress copies a line address for the current line (or the visual range),
-- using the same path :CpRelPath prints:
--
--   path:line
--   path:from-to

local M = {}

--- Build the address text for a line range of the current buffer.
---@param line1 integer
---@param line2 integer
---@return string?, string?
function M.address(line1, line2)
    if vim.api.nvim_buf_get_name(0) == "" then return nil, "requires a named file" end

    local path = vim.fn.expand("%:~:.")
    local range = line1 == line2 and tostring(line1) or string.format("%d-%d", line1, line2)
    return string.format("%s:%s", path, range)
end

function M.setup()
    vim.api.nvim_create_user_command("CpAbsPath", function()
        local path = vim.fn.expand("%:p")
        vim.fn.setreg("+", path)
        vim.notify('Copied "' .. path .. '" to the clipboard!')
    end, {})

    vim.api.nvim_create_user_command("CpRelPath", function()
        local path = vim.fn.expand("%:~:.")
        vim.fn.setreg("+", path)
        vim.notify('Copied "' .. path .. '" to the clipboard!')
    end, {})

    vim.api.nvim_create_user_command("CpAddress", function(args)
        local address, err = M.address(args.line1, args.line2)
        if not address then
            vim.notify("CpAddress: " .. tostring(err), vim.log.levels.WARN)
            return
        end
        vim.fn.setreg("+", address)
        vim.notify("Copied " .. address)
    end, { range = true, desc = "Copy line address as file:line (or :from-to)" })
end

M.setup()

return M
