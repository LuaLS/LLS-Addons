---@meta

---@class luvit.ustring
---@field [integer] string
local ustring = {}

---@return luvit.ustring
function ustring:copy() end

---@return luvit.ustring
function ustring:lower() end

---@return luvit.ustring
function ustring:upper() end

---@return luvit.ustring
function ustring:reverse() end

---@param byteOffset integer
---@param initialByte? integer
---@param initialIndex? integer
---@return integer?
function ustring:index2uindex(byteOffset, initialByte, initialIndex) end

---@param index integer
---@param initialByte? integer
---@param initialIndex? integer
---@return integer?
function ustring:uindex2index(index, initialByte, initialIndex) end

---@param pattern string
---@param replacement string
---@param count? integer
---@return luvit.ustring
function ustring:gsub(pattern, replacement, count) end

---@param first integer
---@param last? integer
---@return luvit.ustring
function ustring:sub(first, last) end

---@param pattern string
---@param start? integer
---@param plain? boolean
---@return integer?
---@return integer?
function ustring:find(pattern, start, plain) end

---@param pattern string
---@return function
function ustring:gmatch(pattern) end

---@param pattern string
---@param start? integer
---@return string? ...
function ustring:match(pattern, start) end

---@param count integer
---@return luvit.ustring
function ustring:rep(count) end

---@param text? string
---@param allowInvalid? boolean
---@return luvit.ustring
function ustring.new(text, allowInvalid) end

---@return integer
function ustring:len() end

---@param byte integer
---@return integer
function ustring.chlen(byte) end

---@param template string
---@param ... any
---@return luvit.ustring
function ustring.format(template, ...) end

return ustring
