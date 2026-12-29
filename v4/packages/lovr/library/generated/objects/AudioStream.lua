---@meta

---@class AudioStream: Object
local Methods = {}

---@return number
function Methods:getCapacity() end

---@return number
function Methods:getChannelCount() end

---@return ChannelLayout?
function Methods:getChannelLayout() end

---@return SampleFormat
function Methods:getFormat() end

---@return number
function Methods:getReadCapacity() end

---@return number
function Methods:getSampleRate() end

---@return number
function Methods:getWriteCapacity() end

---@overload fun(count?: number, sound: Sound, offset?: number): number
---@overload fun(count?: number, blob: Blob, offset?: number): number
---@param count? number
---@return number[]
function Methods:read(count) end

---@overload fun(sound: Sound): number
---@overload fun(blob: Blob): number
---@param table number[]
---@return number
function Methods:write(table) end
