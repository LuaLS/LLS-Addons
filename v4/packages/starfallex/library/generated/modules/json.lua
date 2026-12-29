---@meta

json = {}

---@param s string
---@param ignoreConversions? boolean
---@return table
function json.decode(s, ignoreConversions) end

---@param tbl table
---@param prettyPrint? boolean
---@return string
function json.encode(tbl, prettyPrint) end
