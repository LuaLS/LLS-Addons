---@meta

---@class Contact: Object
local Methods = {}

---@return Collider, Collider
function Methods:getColliders() end

---@return number
function Methods:getFriction() end

---@return number, number, number
function Methods:getNormal() end

---@return number
function Methods:getOverlap() end

---@return ... number
function Methods:getPoints() end

---@return number
function Methods:getRestitution() end

---@return Shape, Shape
function Methods:getShapes() end

---@return number, number, number
function Methods:getSurfaceVelocity() end

---@return boolean
function Methods:isEnabled() end

---@param enable boolean
function Methods:setEnabled(enable) end

---@param friction number
function Methods:setFriction(friction) end

---@param restitution number
function Methods:setRestitution(restitution) end

---@overload fun(velocity: vector)
---@param x number
---@param y number
---@param z number
function Methods:setSurfaceVelocity(x, y, z) end
