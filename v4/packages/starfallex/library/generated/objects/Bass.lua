---@meta

---@class Bass
local Methods = {}

---@return number, number, number
function Methods:get3DCone() end

---@return boolean
function Methods:get3DEnabled() end

---@return number
function Methods:getAverageBitRate() end

---@return number
function Methods:getBitsPerSample() end

---@return number
function Methods:getBufferedTime() end

---@param n number
---@param outArray? table
---@return table
function Methods:getFFT(n, outArray) end

---@return number, number, boolean
function Methods:getFade() end

---@return number
function Methods:getFadeMultiplier() end

---@return string
function Methods:getFileName() end

---@return string
function Methods:getFlags() end

---@return number
function Methods:getLength() end

---@return number, number
function Methods:getLevels() end

---@return number
function Methods:getPan() end

---@return number
function Methods:getPitch() end

---@return Vector
function Methods:getPos() end

---@return number
function Methods:getSamplingRate() end

---@return number
function Methods:getState() end

---@return table?
function Methods:getTagsHTTP() end

---@return table?
function Methods:getTagsID3() end

---@return table?
function Methods:getTagsMP4() end

---@return string?
function Methods:getTagsMeta() end

---@return table?
function Methods:getTagsOGG() end

---@return table?
function Methods:getTagsVendor() end

---@return table?
function Methods:getTagsWMA() end

---@return number
function Methods:getTime() end

---@return number
function Methods:getVolume() end

---@return boolean
function Methods:is2D() end

---@return boolean
function Methods:is3D() end

---@return boolean
function Methods:isBlockStreamed() end

---@return boolean
function Methods:isLooping() end

---@return boolean
function Methods:isOnline() end

---@return boolean
function Methods:isPaused() end

---@return boolean
function Methods:isPlaying() end

---@return boolean
function Methods:isStalled() end

---@return boolean
function Methods:isStopped() end

---@return boolean
function Methods:isValid() end

function Methods:pause() end

function Methods:play() end

---@param innerAngle number
---@param outerAngle number
---@param outerVolume number
function Methods:set3DCone(innerAngle, outerAngle, outerVolume) end

---@param min number
---@param max number
---@param useSimpleFading? boolean
function Methods:setFade(min, max, useSimpleFading) end

---@param loop boolean
function Methods:setLooping(loop) end

---@param pan number
function Methods:setPan(pan) end

---@param pitch number
function Methods:setPitch(pitch) end

---@param pos Vector
function Methods:setPos(pos) end

---@param time number
---@param dontDecode? boolean
function Methods:setTime(time, dontDecode) end

---@param vol number
function Methods:setVolume(vol) end

function Methods:stop() end
