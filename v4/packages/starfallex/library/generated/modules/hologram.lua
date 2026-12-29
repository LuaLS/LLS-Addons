---@meta

hologram = {}

---@return boolean
function hologram.canSpawn() end

---@param pos Vector
---@param ang Angle
---@param model string
---@param scale? Vector
---@return Hologram?
function hologram.create(pos, ang, model, scale) end

---@return number
function hologram.hologramsLeft() end

function hologram.removeAll() end
