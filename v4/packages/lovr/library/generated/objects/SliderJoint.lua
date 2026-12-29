---@meta

---@class SliderJoint: Joint
local Methods = {}

---@return number, number, number
function Methods:getAxis() end

---@return number
function Methods:getFriction() end

---@return number, number
function Methods:getLimits() end

---@return number, number
function Methods:getMaxMotorForce() end

---@return number
function Methods:getMotorForce() end

---@return MotorMode?
function Methods:getMotorMode() end

---@return number, number
function Methods:getMotorSpring() end

---@return number
function Methods:getMotorTarget() end

---@return number
function Methods:getPosition() end

---@return number, number
function Methods:getSpring() end

---@param friction number
function Methods:setFriction(friction) end

---@overload fun()
---@param min number
---@param max number
function Methods:setLimits(min, max) end

---@param positive? number
---@param negative? number
function Methods:setMaxMotorForce(positive, negative) end

---@overload fun()
---@param mode MotorMode
function Methods:setMotorMode(mode) end

---@param frequency? number
---@param damping? number
function Methods:setMotorSpring(frequency, damping) end

---@param target number
function Methods:setMotorTarget(target) end

---@param frequency? number
---@param damping? number
function Methods:setSpring(frequency, damping) end
