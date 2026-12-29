---@meta

---@class ConeJoint: Joint
local Methods = {}

---@return number, number, number
function Methods:getAxis() end

---@return number
function Methods:getLimit() end

---@param limit number
function Methods:setLimit(limit) end
