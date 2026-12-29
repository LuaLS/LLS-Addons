---@meta

---@class Particle
local Methods = {}

---@return Angle
function Methods:getAngleVelocity() end

---@return Angle
function Methods:getAngles() end

---@return Color
function Methods:getColor() end

---@return Vector
function Methods:getPos() end

---@return number
function Methods:getRoll() end

---@return Vector
function Methods:getVelocity() end

---@param airResistance number
function Methods:setAirResistance(airResistance) end

---@param angVel Angle
function Methods:setAngleVelocity(angVel) end

---@param ang Angle
function Methods:setAngles(ang) end

---@param bounce number
function Methods:setBounce(bounce) end

---@param shouldCollide boolean
function Methods:setCollide(shouldCollide) end

---@param col Color
function Methods:setColor(col) end

---@param gravity Vector
function Methods:setGravity(gravity) end

---@param useLighting boolean
function Methods:setLighting(useLighting) end

---@param mat Material
function Methods:setMaterial(mat) end

---@param pos Vector
function Methods:setPos(pos) end

---@param roll number
function Methods:setRoll(roll) end

---@param rollDelta number
function Methods:setRollDelta(rollDelta) end

---@param vel Vector
function Methods:setVelocity(vel) end

---@param doScale boolean
function Methods:setVelocityScale(doScale) end
