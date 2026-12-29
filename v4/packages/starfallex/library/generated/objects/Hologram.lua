---@meta

---@class Hologram: Entity
local Methods = {}

---@param effect number
function Methods:addEffects(effect) end

---@param noTint? boolean
function Methods:draw(noTint) end

---@return Vector?
function Methods:getPlayerColor() end

---@return Vector
function Methods:getScale() end

---@return boolean
function Methods:getSuppressEngineLighting() end

function Methods:remove() end

---@param effect number
function Methods:removeEffects(effect) end

---@param angvel Angle
function Methods:setAngVel(angvel) end

---@param ang Angle
function Methods:setAngles(ang) end

---@param animation number|string
---@param frame? number
---@param rate? number
function Methods:setAnimation(animation, frame, rate) end

---@param index number
---@param enabled boolean
---@param origin? Vector
---@param normal? Vector
---@param entity? Entity
function Methods:setClip(index, enabled, origin, normal, entity) end

---@param mode number
function Methods:setCullMode(mode) end

---@param val number
function Methods:setFilterMag(val) end

---@param val number
function Methods:setFilterMin(val) end

---@param ang Angle
function Methods:setLocalAngles(ang) end

---@param angvel Angle
function Methods:setLocalAngularVelocity(angvel) end

---@param vec Vector
function Methods:setLocalPos(vec) end

---@param vel Vector
function Methods:setLocalVelocity(vel) end

---@param model string
function Methods:setModel(model) end

---@param Movetype number
function Methods:setMoveType(Movetype) end

---@param color? Vector
function Methods:setPlayerColor(color) end

---@param vec Vector
function Methods:setPos(vec) end

---@param group? number
function Methods:setRenderGroup(group) end

---@param mat VMatrix
function Methods:setRenderMatrix(mat) end

---@param scale Vector
function Methods:setScale(scale) end

---@param size Vector
function Methods:setSize(size) end

---@param vel Vector
function Methods:setVel(vel) end

---@param suppress boolean
function Methods:suppressEngineLighting(suppress) end
