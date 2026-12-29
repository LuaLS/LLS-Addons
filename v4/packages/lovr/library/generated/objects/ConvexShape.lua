---@meta

---@class ConvexShape: Shape
local Methods = {}

---@param index number
---@return table
function Methods:getFace(index) end

---@return number
function Methods:getFaceCount() end

---@param index number
---@return number, number, number
function Methods:getPoint(index) end

---@return number
function Methods:getPointCount() end

---@return number
function Methods:getScale() end
