---@meta

sound = {}

---@return boolean
function sound.canCreate() end

---@return boolean
function sound.canEmitSound() end

---@param ent Entity
---@param path string
---@param nofilter? boolean
---@return Sound
function sound.create(ent, path, nofilter) end

---@param path string
---@return number
function sound.duration(path) end

---@param snd string
---@param position Vector
---@param soundLevel? number
---@param pitchPercent? number
---@param volume? number
---@param channel? number
---@param dsp? number
---@param nofilter? boolean
function sound.emitSound(snd, position, soundLevel, pitchPercent, volume, channel, dsp, nofilter) end

---@return number
function sound.emitSoundsLeft() end

---@param path string
---@return boolean
function sound.exists(path) end

---@return number
function sound.soundsLeft() end
