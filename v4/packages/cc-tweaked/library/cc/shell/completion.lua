---@meta

local M = {}

---@param shell table
---@param text string
---@return string[]
function M.file(shell, text) end

---@param shell table
---@param text string
---@return string[]
function M.dir(shell, text) end

---@param shell table
---@param text string
---@param previous string[]
---@param addSpace? boolean
---@return string[]
function M.dirOrFile(shell, text, previous, addSpace) end

---@param shell table
---@param text string
---@return string[]
function M.program(shell, text) end

---@param shell table
---@param text string
---@param previous string[]
---@param starting? integer
---@return string[]?
function M.programWithArgs(shell, text, previous, starting) end

---@param shell table
---@param text string
---@param previous string[]
---@return string[]
function M.help(shell, text, previous) end

---@param shell table
---@param text string
---@param previous string[]
---@param choices string[]
---@param addSpace? boolean
---@return string[]
function M.choice(shell, text, previous, choices, addSpace) end

---@param shell table
---@param text string
---@param previous string[]
---@param addSpace? boolean
---@return string[]
function M.peripheral(shell, text, previous, addSpace) end

---@param shell table
---@param text string
---@param previous string[]
---@param addSpace? boolean
---@return string[]
function M.side(shell, text, previous, addSpace) end

---@param shell table
---@param text string
---@param previous string[]
---@param addSpace? boolean
---@return string[]
function M.setting(shell, text, previous, addSpace) end

---@param shell table
---@param text string
---@param previous string[]
---@param addSpace? boolean
---@return string[]
function M.command(shell, text, previous, addSpace) end

---@param ... function|table
---@return ccTweaked.shell.Completion
function M.build(...) end

return M
