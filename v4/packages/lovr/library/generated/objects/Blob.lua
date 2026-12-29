---@meta

---@class Blob: Object
local Methods = {}

---@param offset? number
---@param count? number
---@return ... number
function Methods:getF32(offset, count) end

---@param offset? number
---@param count? number
---@return ... number
function Methods:getF64(offset, count) end

---@param offset? number
---@param count? number
---@return ... number
function Methods:getI16(offset, count) end

---@param offset? number
---@param count? number
---@return ... number
function Methods:getI32(offset, count) end

---@param offset? number
---@param count? number
---@return ... number
function Methods:getI8(offset, count) end

---@return string
function Methods:getName() end

---@return userdata
function Methods:getPointer() end

---@return number
function Methods:getSize() end

---@param offset? number
---@param size? number
---@return string
function Methods:getString(offset, size) end

---@param offset? number
---@param count? number
---@return ... number
function Methods:getU16(offset, count) end

---@param offset? number
---@param count? number
---@return ... number
function Methods:getU32(offset, count) end

---@param offset? number
---@param count? number
---@return ... number
function Methods:getU8(offset, count) end

---@overload fun(offset: number, table: number[])
---@param offset number
---@param ... number
function Methods:setF32(offset, ...) end

---@overload fun(offset: number, table: number[])
---@param offset number
---@param ... number
function Methods:setF64(offset, ...) end

---@overload fun(offset: number, table: number[])
---@param offset number
---@param ... number
function Methods:setI16(offset, ...) end

---@overload fun(offset: number, table: number[])
---@param offset number
---@param ... number
function Methods:setI32(offset, ...) end

---@overload fun(offset: number, table: number[])
---@param offset number
---@param ... number
function Methods:setI8(offset, ...) end

---@overload fun(offset: number, table: number[])
---@param offset number
---@param ... number
function Methods:setU16(offset, ...) end

---@overload fun(offset: number, table: number[])
---@param offset number
---@param ... number
function Methods:setU32(offset, ...) end

---@overload fun(offset: number, table: number[])
---@param offset number
---@param ... number
function Methods:setU8(offset, ...) end
