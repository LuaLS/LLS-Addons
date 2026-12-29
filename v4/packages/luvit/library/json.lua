---@meta

---@class luvit.json
---@field null table
---@field original_version string
---@field using_lpeg? boolean
local json = {}

---@overload fun(value: any, state: table): string|true
---@param value any
---@return string
function json.encode(value) end

---@overload fun(value: any, state: table): string|true
---@param value any
---@return string
function json.stringify(value) end

---@param text string
---@param position? integer
---@param nullValue? any
---@param ... table
---@return any
---@return integer
---@return string?
function json.decode(text, position, nullValue, ...) end

---@param text string
---@param position? integer
---@param nullValue? any
---@param ... table
---@return any
---@return integer
---@return string?
function json.parse(text, position, nullValue, ...) end

---@param text string
---@return string
function json.quotestring(text) end

---@param state table
function json.addnewline(state) end

---@param reason string
---@param value any
---@param state table
---@param defaultMessage string
---@return string
function json.encodeexception(reason, value, state, defaultMessage) end

---@return luvit.json
function json.use_lpeg() end

return json
