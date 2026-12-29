---@meta

---@class love.Decoder: love.Object
local Decoder = {}

---@return love.Decoder
function Decoder:clone() end

---@return love.SoundData?
function Decoder:decode() end

---@return number
function Decoder:getBitDepth() end

---@return number
function Decoder:getChannelCount() end

---@return number
function Decoder:getChannels() end

---@return number
function Decoder:getDuration() end

---@return number
function Decoder:getSampleRate() end

---@param offset number
function Decoder:seek(offset) end

---@class love.SoundData: love.Data
local SoundData = {}

---@return love.SoundData
function SoundData:clone() end

---@return number
function SoundData:getBitDepth() end

---@return number
function SoundData:getChannelCount() end

---@return number
function SoundData:getChannels() end

---@return number
function SoundData:getDuration() end

---@param index number
---@param channel? number
---@return number
function SoundData:getSample(index, channel) end

---@return number
function SoundData:getSampleCount() end

---@return number
function SoundData:getSampleRate() end

---@return boolean
function SoundData:release() end

---@overload fun(self: love.SoundData, index: number, channel: number, sample: number)
---@param index number
---@param sample number
function SoundData:setSample(index, sample) end
