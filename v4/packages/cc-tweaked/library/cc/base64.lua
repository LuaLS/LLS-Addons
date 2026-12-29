---@meta

local M = {}

---@param text string
---@param alternate? string
---@return string
function M.encode(text, alternate) end

---@param text string
---@param alternate? string
---@return ...([string]|[nil,string])
function M.decode(text, alternate) end

return M
