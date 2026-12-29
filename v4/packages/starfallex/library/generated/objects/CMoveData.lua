---@meta

---@class CMoveData
local Methods = {}

---@return number
function Methods:getButtons() end

---@return Angle
function Methods:getEyeAngles() end

---@return number
function Methods:getForwardSpeed() end

---@return number
function Methods:getImpulse() end

---@return number
function Methods:getMaxClientSpeed() end

---@return number
function Methods:getMaxSpeed() end

---@return number
function Methods:getOldButtons() end

---@return Vector
function Methods:getOrigin() end

---@return number
function Methods:getSideSpeed() end

---@return number
function Methods:getUpSpeed() end

---@return Vector
function Methods:getVelocity() end

---@param buttons number
---@return boolean
function Methods:keyDown(buttons) end

---@param buttons number
---@return boolean
function Methods:keyDownLast(buttons) end

---@param buttons number
---@return boolean
function Methods:keyPressed(buttons) end

---@param buttons number
---@return boolean
function Methods:keyReleased(buttons) end
