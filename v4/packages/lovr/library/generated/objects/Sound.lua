---@meta

---@class Sound: Object
local Methods = {}

---@return Blob
function Methods:getBlob() end

---@return number
function Methods:getByteStride() end

---@return number
function Methods:getChannelCount() end

---@return ChannelLayout?
function Methods:getChannelLayout() end

---@return number
function Methods:getDuration() end

---@return SampleFormat
function Methods:getFormat() end

---@param offset number
---@return ... number
function Methods:getFrame(offset) end

---@return number
function Methods:getFrameCount() end

---@overload fun(t: table, count?: number, srcOffset?: number, dstOffset?: number): (number[], number)
---@overload fun(blob: Blob, count?: number, srcOffset?: number, dstOffset?: number): number
---@overload fun(sound: Sound, count?: number, srcOffset?: number, dstOffset?: number): number
---@param count? number
---@param srcOffset? number
---@return number[], number
function Methods:getFrames(count, srcOffset) end

---@return number
function Methods:getSampleCount() end

---@return number
function Methods:getSampleRate() end

---@return boolean
function Methods:isCompressed() end

---@param offset number
---@param ... number
function Methods:setFrame(offset, ...) end

---@param source table|Blob|Sound
---@param count? number
---@param dstOffset? number
---@param srcOffset? number
---@return number
function Methods:setFrames(source, count, dstOffset, srcOffset) end
