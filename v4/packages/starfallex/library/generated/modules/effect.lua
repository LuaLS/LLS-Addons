---@meta

effect = {}

---@param pos Vector
---@param lifetime number
---@param startRad number
---@param endRad number
---@param width number
---@param amplitude number
---@param color Color
---@param speed? number
---@param flags? number
---@param framerate? number
---@param material? string
function effect.beamRingPoint(pos, lifetime, startRad, endRad, width, amplitude, color, speed, flags, framerate, material) end

---@return boolean
function effect.canCreate() end

---@param name string
---@param data table
---@param nofilter? boolean
function effect.create(name, data, nofilter) end

---@return number
function effect.effectsLeft() end
