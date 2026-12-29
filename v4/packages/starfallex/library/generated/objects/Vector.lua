---@meta

---@class Vector
---@field x number
---@field y number
---@field z number
---@field [integer] number
---@operator unm: Vector
---@operator add(Vector): Vector
---@operator sub(Vector): Vector
---@operator mul(Vector): Vector
---@operator mul(number): Vector
---@operator div(Vector): Vector
---@operator div(number): Vector
local Methods = {}

---@param v Vector
function Methods:add(v) end

---@return Vector
function Methods:clone() end

---@param v Vector
---@return Vector
function Methods:cross(v) end

---@param n number
function Methods:div(n) end

---@param v Vector
---@return number
function Methods:dot(v) end

---@return Angle
function Methods:getAngle() end

---@param v Vector
---@return Angle
function Methods:getAngleEx(v) end

---@return Vector, Vector
function Methods:getBasis() end

---@return Color
function Methods:getColor() end

---@param v Vector
---@return number
function Methods:getDistance(v) end

---@param v Vector
---@return number
function Methods:getDistanceSqr(v) end

---@return number
function Methods:getLength() end

---@return number
function Methods:getLength2D() end

---@return number
function Methods:getLength2DSqr() end

---@return number
function Methods:getLengthSqr() end

---@return Vector
function Methods:getNormalized() end

---@param up Vector
---@return Quaternion
function Methods:getQuaternion(up) end

---@param ang number
---@return Quaternion
function Methods:getQuaternionFromAxis(ang) end

---@return Quaternion
function Methods:getQuaternionFromRotation() end

---@param b Angle
---@return Vector
function Methods:getRotated(b) end

---@param v Vector
---@param t number
---@return boolean
function Methods:isEqualTol(v, t) end

---@return boolean
function Methods:isInWorld() end

---@return boolean
function Methods:isZero() end

---@param n number
function Methods:mul(n) end

function Methods:normalize() end

---@param b Angle
function Methods:rotate(b) end

---@param axis Vector
---@param degrees? number
---@param radians? number
---@return Vector
function Methods:rotateAroundAxis(axis, degrees, radians) end

---@param idp number
function Methods:round(idp) end

---@param v Vector
function Methods:set(v) end

---@param x number
---@return Vector
function Methods:setX(x) end

---@param y number
---@return Vector
function Methods:setY(y) end

---@param z number
---@return Vector
function Methods:setZ(z) end

function Methods:setZero() end

---@param v Vector
function Methods:sub(v) end

---@return table
function Methods:toScreen() end

---@param v Vector
function Methods:vdiv(v) end

---@param v Vector
function Methods:vmul(v) end

---@param v1 Vector
---@param v2 Vector
---@return boolean
function Methods:withinAABox(v1, v2) end
