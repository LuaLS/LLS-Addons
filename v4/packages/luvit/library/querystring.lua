---@meta

local querystring = {}

---@param text string
---@return string
function querystring.urlencode(text) end

---@param text string
---@return string
function querystring.urldecode(text) end

---@param text string
---@param separator? string
---@param equals? string
---@return table<string,string|string[]>
function querystring.parse(text, separator, equals) end

---@param parameters table
---@param separator? string
---@param equals? string
---@return string
function querystring.stringify(parameters, separator, equals) end

return querystring
