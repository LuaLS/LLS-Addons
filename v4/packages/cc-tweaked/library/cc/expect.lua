---@meta

---@class ccTweaked.Expect
---@overload fun(index: integer, value: any, ...: string): any
local M = {}

---@param index integer
---@param value any
---@param ... string
---@return any
function M.expect(index, value, ...) end

---@param object table
---@param key string|integer
---@param ... string
---@return any
function M.field(object, key, ...) end

---@param value number
---@param minimum? number
---@param maximum? number
---@return number
function M.range(value, minimum, maximum) end

return M
