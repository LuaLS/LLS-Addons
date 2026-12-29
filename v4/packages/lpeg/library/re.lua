---@meta

local re = {}

---@param pattern string|Pattern
---@param defs? table
---@return Pattern
function re.compile(pattern, defs) end

---@param subject string
---@param pattern string|Pattern
---@param init? integer
---@return integer? first
---@return integer? last
function re.find(subject, pattern, init) end

---@param subject string
---@param pattern string|Pattern
---@param replacement string|number|table|function
---@return string
function re.gsub(subject, pattern, replacement) end

---@param subject string
---@param pattern string|Pattern
---@return any ...
function re.match(subject, pattern) end

function re.updatelocale() end

return re
