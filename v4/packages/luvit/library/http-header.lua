---@meta

local header = { headerMeta = {} }

---@param headers? table
---@return table
function header.newHeaders(headers) end

---@param headers? table
---@return table
function header.toHeaders(headers) end

---@param headers? table
---@return table
function header.getHeaders(headers) end

---@param ... table
---@return table
function header.combineHeaders(...) end

return header
