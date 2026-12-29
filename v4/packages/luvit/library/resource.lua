---@meta

---@class luvit.resource
---@field path string
---@field dir string
local resource = {}

---@param path string
---@return string
function resource.resolve(path) end

---@param path string
---@return string
---@return string
function resource.load(path) end

return resource
