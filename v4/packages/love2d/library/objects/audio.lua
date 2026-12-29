---@meta

---@class love.RecordingDevice: love.Object
local RecordingDevice = {}

---@return number
function RecordingDevice:getBitDepth() end

---@return number
function RecordingDevice:getChannelCount() end

---@return love.SoundData?
function RecordingDevice:getData() end

---@return string
function RecordingDevice:getName() end

---@return number
function RecordingDevice:getSampleCount() end

---@return number
function RecordingDevice:getSampleRate() end

---@return boolean
function RecordingDevice:isRecording() end

---@param samples number
---@param rate? number
---@param bits? number
---@param channels? number
---@return boolean
function RecordingDevice:start(samples, rate, bits, channels) end

---@return love.SoundData?
function RecordingDevice:stop() end

---@class love.Source: love.Object
local Source = {}

---@return love.Source
function Source:clone() end

---@return string[]
function Source:getActiveEffects() end

---@return number
function Source:getAirAbsorption() end

---@return number,number
function Source:getAttenuationDistances() end

---@return number
function Source:getChannelCount() end

---@return number
function Source:getChannels() end

---@return number,number,number,number
function Source:getCone() end

---@return number,number,number
function Source:getDirection() end

---@param unit? love.TimeUnit
---@return number
function Source:getDuration(unit) end

---@param name string
---@param filter? table
---@return ...([true,love.FilterSettings?]|[false,nil])
function Source:getEffect(name, filter) end

---@param filter? table
---@return love.FilterSettings?
function Source:getFilter(filter) end

---@return number
function Source:getFreeBufferCount() end

---@return number
function Source:getPitch() end

---@return number,number,number
function Source:getPosition() end

---@return number
function Source:getRolloff() end

---@return love.SourceType
function Source:getType() end

---@return number,number,number
function Source:getVelocity() end

---@return number
function Source:getVolume() end

---@return number,number
function Source:getVolumeLimits() end

---@return boolean
function Source:isLooping() end

---@return boolean
function Source:isPlaying() end

---@return boolean
function Source:isRelative() end

function Source:pause() end

---@return boolean
function Source:play() end

---@overload fun(self: love.Source, data: love.SoundData, offset: number, length: number): boolean
---@overload fun(self: love.Source, data: lightuserdata, offset: number, length: number, sampleRate: number, bitDepth: number, channels: number): boolean
---@param data love.SoundData
---@param length? number
---@return boolean
function Source:queue(data, length) end

---@param offset number
---@param unit? love.TimeUnit
function Source:seek(offset, unit) end

---@param amount number
function Source:setAirAbsorption(amount) end

---@param reference number
---@param maximum number
function Source:setAttenuationDistances(reference, maximum) end

---@param inner number
---@param outer number
---@param outerVolume? number
---@param outerHighGain? number
function Source:setCone(inner, outer, outerVolume, outerHighGain) end

---@param x number
---@param y number
---@param z number
function Source:setDirection(x, y, z) end

---@param name string
---@param settings? boolean|love.FilterSettings
---@return boolean
function Source:setEffect(name, settings) end

---@param settings? love.FilterSettings
---@return boolean
function Source:setFilter(settings) end

---@param looping boolean
function Source:setLooping(looping) end

---@param pitch number
function Source:setPitch(pitch) end

---@param x number
---@param y number
---@param z number
function Source:setPosition(x, y, z) end

---@param relative boolean
function Source:setRelative(relative) end

---@param rolloff number
function Source:setRolloff(rolloff) end

---@param x number
---@param y number
---@param z number
function Source:setVelocity(x, y, z) end

---@param volume number
function Source:setVolume(volume) end

---@param minimum number
---@param maximum number
function Source:setVolumeLimits(minimum, maximum) end

function Source:stop() end

---@param unit? love.TimeUnit
---@return number
function Source:tell(unit) end
