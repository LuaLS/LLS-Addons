---@meta

---@class AudioMesh: Object
local Methods = {}

---@return AudioMesh
function Methods:clone() end

---@return number, number, number, number
function Methods:getOrientation() end

---@return number, number, number, number, number, number, number
function Methods:getPose() end

---@return number, number, number
function Methods:getPosition() end

---@return number, number, number
function Methods:getScale() end

---@return number, number, number, number, number, number, number, number, number, number
function Methods:getTransform() end

---@return boolean
function Methods:isEnabled() end

---@param enabled boolean
function Methods:setEnabled(enabled) end

---@overload fun(orientation: quaternion)
---@param angle number
---@param ax number
---@param ay number
---@param az number
function Methods:setOrientation(angle, ax, ay, az) end

---@overload fun(position: vector, orientation: quaternion)
---@param x number
---@param y number
---@param z number
---@param angle number
---@param ax number
---@param ay number
---@param az number
function Methods:setPose(x, y, z, angle, ax, ay, az) end

---@overload fun(position: vector)
---@param x number
---@param y number
---@param z number
function Methods:setPosition(x, y, z) end

---@overload fun(scale: vector)
---@param sx number
---@param sy number
---@param sz number
function Methods:setScale(sx, sy, sz) end

---@overload fun(position: vector, scale: vector, orientation: quaternion)
---@overload fun(transform: Mat4)
---@param x number
---@param y number
---@param z number
---@param sx number
---@param sy number
---@param sz number
---@param angle number
---@param ax number
---@param ay number
---@param az number
function Methods:setTransform(x, y, z, sx, sy, sz, angle, ax, ay, az) end
