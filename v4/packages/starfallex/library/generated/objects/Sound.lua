---@meta

---@class Sound
local Methods = {}

function Methods:destroy() end

---@return number
function Methods:getDSP() end

---@return number
function Methods:getSoundLevel() end

---@return boolean
function Methods:isPlaying() end

function Methods:play() end

---@param dsp number
function Methods:setDSP(dsp) end

---@param pitch number
---@param fade? number
function Methods:setPitch(pitch, fade) end

---@param level number
function Methods:setSoundLevel(level) end

---@param vol number
---@param fade? number
function Methods:setVolume(vol, fade) end

---@param fade? number
function Methods:stop(fade) end
