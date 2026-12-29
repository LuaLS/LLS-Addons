---@meta

---@class luvit.prettyPrint
---@field theme table
---@field stdin userdata
---@field stdout userdata
---@field stderr userdata
local pretty = {}

---@param ... any
function pretty.print(...) end

---@param ... any
function pretty.prettyPrint(...) end

---@param text string
---@return string
function pretty.strip(text) end

---@param index? integer
function pretty.loadColors(index) end

---@param name string
---@return string
function pretty.color(name) end

---@param name string
---@param text string
---@param resetName? string
---@return string
function pretty.colorize(name, text, resetName) end

---@param value any
---@param recurse? any
---@param noColor? boolean
---@return string
function pretty.dump(value, recurse, noColor) end

return pretty
