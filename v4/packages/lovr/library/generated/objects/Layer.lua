---@meta

---@class Layer: Object
local Methods = {}

---@return number, number, number, number
function Methods:getColor() end

---@return number
function Methods:getCurve() end

---@return number, number
function Methods:getDimensions() end

---@return number, number, number, number
function Methods:getOrientation() end

---@return Device?
function Methods:getOrigin() end

---@deprecated
---@return Pass
function Methods:getPass() end

---@return number, number, number, number, number, number, number
function Methods:getPose() end

---@return number, number, number
function Methods:getPosition() end

---@return Texture
function Methods:getTexture() end

---@return number, number, number, number
function Methods:getViewport() end

---@overload fun(t: number[])
---@overload fun(hex: number, a?: number)
---@param r number
---@param g number
---@param b number
---@param a? number
function Methods:setColor(r, g, b, a) end

---@param curve? number
function Methods:setCurve(curve) end

---@param width number
---@param height number
function Methods:setDimensions(width, height) end

---@overload fun(orientation: quaternion)
---@param angle number
---@param ax number
---@param ay number
---@param az number
function Methods:setOrientation(angle, ax, ay, az) end

---@param device? Device
function Methods:setOrigin(device) end

---@overload fun(position: vector, orientation: quaternion)
---@param x number
---@param y number
---@param z number
---@param angle number
---@param ax number
---@param ay number
---@param az number
function Methods:setPose(x, y, z, angle, ax, ay, az) end

---@param x number
---@param y number
---@param z number
function Methods:setPosition(x, y, z) end

---@param x number
---@param y number
---@param w number
---@param h number
function Methods:setViewport(x, y, w, h) end
