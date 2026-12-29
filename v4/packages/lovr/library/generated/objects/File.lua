---@meta

---@class File: Object
local Methods = {}

---@return OpenMode
function Methods:getMode() end

---@return string
function Methods:getPath() end

---@return ...([number]|[nil,string])
function Methods:getSize() end

---@return boolean
function Methods:isEOF() end

---@param bytes? number
---@return ...([string,number]|[nil,string])
function Methods:read(bytes) end

---@param offset number
---@return ...([true]|[false,string])
function Methods:seek(offset) end

---@return number?
function Methods:tell() end

---@overload fun(blob: Blob, size?: number): (...([true]|[false,string]))
---@param string string
---@param size? number
---@return ...([true]|[false,string])
function Methods:write(string, size) end
