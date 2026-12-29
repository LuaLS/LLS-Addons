---@meta

---@class Curve: Object
local Methods = {}

---@param x number
---@param y number
---@param z number
---@param index? number
function Methods:addPoint(x, y, z, index) end

---@param t number
---@return number, number, number
function Methods:evaluate(t) end

---@param t? number
---@param iterations? number
---@return number
function Methods:getLength(t, iterations) end

---@param index number
---@return number, number, number
function Methods:getPoint(index) end

---@return number
function Methods:getPointCount() end

---@param t number
---@return number, number, number
function Methods:getTangent(t) end

---@param index number
function Methods:removePoint(index) end

---@param n? number
---@param t1? number
---@param t2? number
---@return number[]
function Methods:render(n, t1, t2) end

---@param index number
---@param x number
---@param y number
---@param z number
function Methods:setPoint(index, x, y, z) end

---@param t1 number
---@param t2 number
---@return Curve
function Methods:slice(t1, t2) end

---@param distance number
---@param iterations? number
---@return number
function Methods:step(distance, iterations) end
