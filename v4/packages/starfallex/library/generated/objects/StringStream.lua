---@meta

---@class StringStream
local Methods = {}

---@return string
function Methods:getString() end

---@param length number
---@return string
function Methods:read(length) end

---@return number
function Methods:readDouble() end

---@param callback? function
---@return Entity
function Methods:readEntity(callback) end

---@return number
function Methods:readFloat() end

---@return number
function Methods:readInt16() end

---@return number
function Methods:readInt32() end

---@return number
function Methods:readInt8() end

---@return string
function Methods:readString() end

---@return number
function Methods:readUInt16() end

---@return number
function Methods:readUInt32() end

---@return number
function Methods:readUInt8() end

---@param byte number
---@param trim boolean
---@return string
function Methods:readUntil(byte, trim) end

---@param pos number
function Methods:seek(pos) end

---@param endian string
function Methods:setEndian(endian) end

---@return number
function Methods:size() end

---@param length number
function Methods:skip(length) end

---@return number
function Methods:tell() end

---@param data string
function Methods:write(data) end

---@param x number
function Methods:writeDouble(x) end

---@param e Entity
function Methods:writeEntity(e) end

---@param x number
function Methods:writeFloat(x) end

---@param x number
function Methods:writeInt16(x) end

---@param x number
function Methods:writeInt32(x) end

---@param x number
function Methods:writeInt8(x) end

---@param str string
function Methods:writeString(str) end

---@param x number
function Methods:writeUInt16(x) end

---@param x number
function Methods:writeUInt32(x) end

---@param x number
function Methods:writeUInt8(x) end
