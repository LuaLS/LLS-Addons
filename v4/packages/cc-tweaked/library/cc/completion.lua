---@meta

local M = {}

---@param prefix string
---@param choices string[]
---@param addSpace? boolean
---@return string[]
function M.choice(prefix, choices, addSpace) end

---@param prefix string
---@param addSpace? boolean
---@return string[]
function M.peripheral(prefix, addSpace) end

---@param prefix string
---@param addSpace? boolean
---@return string[]
function M.side(prefix, addSpace) end

---@param prefix string
---@param addSpace? boolean
---@return string[]
function M.setting(prefix, addSpace) end

---@param prefix string
---@param addSpace? boolean
---@return string[]
function M.command(prefix, addSpace) end

return M
