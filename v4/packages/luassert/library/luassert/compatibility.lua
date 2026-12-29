---@meta luassert.compatibility

local compatibility = {}

---Use luassert.util.unpack.
---@deprecated
---@param values table
---@param first? integer
---@param last? integer
---@return ...any
function compatibility.unpack(values, first, last) end

return compatibility
