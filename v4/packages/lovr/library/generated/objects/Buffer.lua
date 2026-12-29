---@meta

---@class Buffer: Object
local Methods = {}

---@param offset? number
---@param extent? number
---@param value? number
function Methods:clear(offset, extent, value) end

---@param index? number
---@param count? number
---@return table
function Methods:getData(index, count) end

---@return Lovr.Graphics.Buffer.GetFormat.Format[]?
function Methods:getFormat() end

---@return number?
function Methods:getLength() end

---@return number
function Methods:getSize() end

---@return number?
function Methods:getStride() end

---@param offset? number
---@param extent? number
---@return Blob
function Methods:newBlob(offset, extent) end

---@param offset? number
---@param extent? number
---@return Readback
function Methods:newReadback(offset, extent) end

---@overload fun(...: number)
---@overload fun(vector: any)
---@overload fun(blob: Blob, destinationOffset?: number, sourceOffset?: number, size?: number)
---@overload fun(buffer: Buffer, destinationOffset?: number, sourceOffset?: number, size?: number)
---@param table table
---@param destinationIndex? number
---@param sourceIndex? number
---@param count? number
function Methods:setData(table, destinationIndex, sourceIndex, count) end
