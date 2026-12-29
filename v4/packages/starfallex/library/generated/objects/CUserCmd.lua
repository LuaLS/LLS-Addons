---@meta

---@class CUserCmd
local Methods = {}

---@return number
function Methods:getButtons() end

---@return number
function Methods:getCommandNumber() end

---@return Angle
function Methods:getEyeAngles() end

---@return number
function Methods:getForwardSpeed() end

---@return number
function Methods:getImpulse() end

---@return number
function Methods:getMouseWheel() end

---@return number
function Methods:getMouseX() end

---@return number
function Methods:getMouseY() end

---@return number
function Methods:getSideSpeed() end

---@return number
function Methods:getTickCount() end

---@return number
function Methods:getUpSpeed() end

---@return boolean
function Methods:isForced() end

---@param buttons number
---@return boolean
function Methods:keyDown(buttons) end
