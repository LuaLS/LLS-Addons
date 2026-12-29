---@meta

---@class DistanceJoint: Joint
local Methods = {}

---@return number, number
function Methods:getLimits() end

---@return number, number
function Methods:getSpring() end

---@overload fun()
---@param min? number
---@param max? number
function Methods:setLimits(min, max) end

---@param frequency? number
---@param damping? number
function Methods:setSpring(frequency, damping) end
