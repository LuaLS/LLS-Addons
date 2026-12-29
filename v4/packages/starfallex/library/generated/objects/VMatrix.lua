---@meta

---@class VMatrix
---@operator add(VMatrix): VMatrix
---@operator sub(VMatrix): VMatrix
---@operator mul(VMatrix): VMatrix
---@operator mul(Vector): Vector
local Methods = {}

---@return VMatrix
function Methods:clone() end

---@return Angle
function Methods:getAngles() end

---@return Vector, number
function Methods:getAxisAngle() end

---@param row number
---@param column number
---@return number
function Methods:getField(row, column) end

---@return Vector
function Methods:getForward() end

---@return VMatrix
function Methods:getInverse() end

---@return VMatrix
function Methods:getInverseTR() end

---@return Vector
function Methods:getRight() end

---@param axis Vector
---@param ang number
---@return VMatrix
function Methods:getRotatedAroundAxis(axis, ang) end

---@return Vector
function Methods:getScale() end

---@return Vector
function Methods:getTranslation() end

---@return Vector
function Methods:getUp() end

---@return boolean
function Methods:invert() end

function Methods:invertTR() end

---@return boolean
function Methods:isIdentity() end

---@return boolean
function Methods:isRotationMatrix() end

---@param ang Angle
function Methods:rotate(ang) end

---@param vec Vector
function Methods:scale(vec) end

---@param num number
function Methods:scaleTranslation(num) end

---@param src VMatrix
function Methods:set(src) end

---@param ang Angle
function Methods:setAngles(ang) end

---@param axis Vector
---@param ang number
function Methods:setAxisAngle(axis, ang) end

---@param row number
---@param column number
---@param value number
function Methods:setField(row, column, value) end

---@param forward Vector
function Methods:setForward(forward) end

function Methods:setIdentity() end

---@param right Vector
function Methods:setRight(right) end

---@param vec Vector
function Methods:setScale(vec) end

---@param vec Vector
function Methods:setTranslation(vec) end

---@param ... number
function Methods:setUnpacked(...) end

---@param up Vector
function Methods:setUp(up) end

---@return table
function Methods:toTable() end

---@param vec Vector
function Methods:translate(vec) end

---@return number ...
function Methods:unpack() end
