---@meta

---@class File
local Methods = {}

function Methods:close() end

---@return boolean
function Methods:endOfFile() end

function Methods:flush() end

---@param n number
---@return string
function Methods:read(n) end

---@return boolean
function Methods:readBool() end

---@return number
function Methods:readByte() end

---@return number
function Methods:readDouble() end

---@return number
function Methods:readFloat() end

---@return string
function Methods:readLine() end

---@return number
function Methods:readLong() end

---@return number
function Methods:readShort() end

---@return string
function Methods:readUInt64() end

---@return number
function Methods:readULong() end

---@return number
function Methods:readUShort() end

---@param n number
function Methods:seek(n) end

---@return number
function Methods:size() end

---@param n number
---@return number
function Methods:skip(n) end

---@return number
function Methods:tell() end

---@param str string
function Methods:write(str) end

---@param x boolean
function Methods:writeBool(x) end

---@param x number
function Methods:writeByte(x) end

---@param x number
function Methods:writeDouble(x) end

---@param x number
function Methods:writeFloat(x) end

---@param x number
function Methods:writeLong(x) end

---@param x number
function Methods:writeShort(x) end

---@param x string
function Methods:writeUInt64(x) end

---@param x number
function Methods:writeULong(x) end

---@param x number
function Methods:writeUShort(x) end
