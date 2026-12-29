---@meta

---@class Angle
---@field p number
---@field y number
---@field r number
---@field [integer] number
---@operator unm: Angle
---@operator add(Angle): Angle
---@operator sub(Angle): Angle
---@operator mul(Angle): Angle
---@operator mul(number): Angle
---@operator div(Angle): Angle
---@operator div(number): Angle
local Methods = {}

---@return Angle
function Methods:clone() end

---@return Vector
function Methods:getForward() end

---@return Quaternion
function Methods:getQuaternion() end

---@return Vector
function Methods:getRight() end

---@return Vector
function Methods:getUp() end

---@return boolean
function Methods:isZero() end

---@param v Vector
---@param deg? number
---@param rad? number
---@return Angle
function Methods:rotateAroundAxis(v, deg, rad) end

---@param idp? number
function Methods:round(idp) end

---@param b Angle
function Methods:set(b) end

---@param p number
---@return Angle
function Methods:setP(p) end

---@param r number
---@return Angle
function Methods:setR(r) end

---@param y number
---@return Angle
function Methods:setY(y) end

function Methods:setZero() end
