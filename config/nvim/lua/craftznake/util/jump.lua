-- One channel for every jump: the jumplist.
local M = {}

--- Record the current position so <C-o> can return to it.
function M.push()
    vim.cmd("normal! m'")
end

--- Wrap a jump so the position before it lands on the jumplist.
function M.wrap(fn)
    return function(...)
        M.push()
        return fn(...)
    end
end

return M
