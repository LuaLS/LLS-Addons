---@meta

---@class Shape: Object
local Methods = {}

---@overload fun(point: vector): boolean
---@param x number
---@param y number
---@param z number
---@return boolean
function Methods:containsPoint(x, y, z) end

function Methods:destroy() end

---@return number, number, number, number, number, number
function Methods:getAABB() end

---@return number, number, number
function Methods:getCenterOfMass() end

---@return Collider
function Methods:getCollider() end

---@return number
function Methods:getDensity() end

---@return number, number, number, number, number, number, number
function Methods:getInertia() end

---@return number
function Methods:getMass() end

---@return number, number, number, number, number, number, number
function Methods:getOffset() end

---@return number, number, number, number
function Methods:getOrientation() end

---@return number, number, number, number, number, number, number
function Methods:getPose() end

---@return number, number, number
function Methods:getPosition() end

---@return ShapeType
function Methods:getType() end

---@return any
function Methods:getUserData() end

---@return number
function Methods:getVolume() end

---@return boolean
function Methods:isDestroyed() end

---@overload fun(origin: vector, endpoint: vector): (number, number, number, number, number, number, number|nil)
---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@return number, number, number, number, number, number, number|nil
function Methods:raycast(x1, y1, z1, x2, y2, z2) end

---@param density number
function Methods:setDensity(density) end

---@overload fun(position: vector, rotation: quaternion)
---@param x number
---@param y number
---@param z number
---@param angle number
---@param ax number
---@param ay number
---@param az number
function Methods:setOffset(x, y, z, angle, ax, ay, az) end

---@param data any
function Methods:setUserData(data) end
