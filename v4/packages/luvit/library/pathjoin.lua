---@meta

---@class luvit.pathjoin
---@field isWindows boolean
local pathjoin = {}

---@param ... string
---@return string
function pathjoin.pathJoin(...) end

---@param path string
---@return string?
function pathjoin.getPrefix(path) end

---@param path string
---@return string[]
function pathjoin.splitPath(path) end

---@param prefix string|nil
---@param parts string[]
---@param first? integer
---@param last? integer
---@return string
function pathjoin.joinParts(prefix, parts, first, last) end

return pathjoin
