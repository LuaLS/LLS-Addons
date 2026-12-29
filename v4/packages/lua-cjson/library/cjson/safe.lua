---@meta cjson.safe

---@alias cjson.safe.result<T> [T] | [nil, string]

---Only conversion errors are protected. Invalid argument counts and configuration errors still raise exceptions.
---@class cjson.safe: cjson.options
local safe = {}

---Create an independent safe codec with default settings.
---@return cjson.safe
function safe.new() end

---Return JSON on success or nil and an error message on conversion failure.
---@param value any
---@return ...cjson.safe.result<string>
function safe.encode(value) end

---Return the decoded value, including false or cjson.null, or nil and an error message on failure.
---@param text string | number
---@return ...cjson.safe.result<cjson.value>
function safe.decode(text) end

return safe
