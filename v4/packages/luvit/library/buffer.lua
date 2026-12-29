---@meta

---@class luvit.buffer.Buffer: luvit.core.Object
---@field length integer
---@field ctype any
---@field [integer] integer
local Buffer = {}

---@param input string|integer
---@return luvit.buffer.Buffer
function Buffer:new(input) end

---@param input string|integer
function Buffer:initialize(input) end

---@return string
function Buffer:inspect() end

---@param first? integer
---@param last? integer
---@return string
function Buffer:toString(first, last) end

---@param offset integer
---@return integer
function Buffer:readUInt8(offset) end

---@param offset integer
---@param value integer
function Buffer:writeUInt8(offset, value) end

---@param offset integer
---@return integer
function Buffer:readInt8(offset) end

---@param offset integer
---@param value integer
function Buffer:writeInt8(offset, value) end

---@param offset integer
---@return integer
function Buffer:readUInt16LE(offset) end

---@param offset integer
---@param value integer
function Buffer:writeUInt16LE(offset, value) end

---@param offset integer
---@return integer
function Buffer:readUInt16BE(offset) end

---@param offset integer
---@param value integer
function Buffer:writeUInt16BE(offset, value) end

---@param offset integer
---@return integer
function Buffer:readInt16LE(offset) end

---@param offset integer
---@param value integer
function Buffer:writeInt16LE(offset, value) end

---@param offset integer
---@return integer
function Buffer:readInt16BE(offset) end

---@param offset integer
---@param value integer
function Buffer:writeInt16BE(offset, value) end

---@param offset integer
---@return integer
function Buffer:readUInt32LE(offset) end

---@param offset integer
---@param value integer
function Buffer:writeUInt32LE(offset, value) end

---@param offset integer
---@return integer
function Buffer:readUInt32BE(offset) end

---@param offset integer
---@param value integer
function Buffer:writeUInt32BE(offset, value) end

---@param offset integer
---@return integer
function Buffer:readInt32LE(offset) end

---@param offset integer
---@param value integer
function Buffer:writeInt32LE(offset, value) end

---@param offset integer
---@return integer
function Buffer:readInt32BE(offset) end

---@param offset integer
---@param value integer
function Buffer:writeInt32BE(offset, value) end

---@param value any
---@return boolean
function Buffer.isBuffer(value) end

return { Buffer = Buffer }
