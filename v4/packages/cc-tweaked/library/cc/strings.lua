---@meta

local M = {}

---@param text string
---@param width? integer
---@return string[]
function M.wrap(text, width) end

---@param line string
---@param width? integer
---@return string
function M.ensure_width(line, width) end

---@param text string
---@param delimiter string
---@param plain? boolean
---@param limit? integer
---@return string[]
function M.split(text, delimiter, plain, limit) end

return M
