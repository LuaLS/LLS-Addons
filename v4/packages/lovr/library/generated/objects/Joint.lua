---@meta

---@class Joint: Object
local Methods = {}

function Methods:destroy() end

---@return number, number, number, number, number, number
function Methods:getAnchors() end

---@return Collider, Collider
function Methods:getColliders() end

---@return number
function Methods:getForce() end

---@return number
function Methods:getPriority() end

---@return number
function Methods:getTorque() end

---@return JointType
function Methods:getType() end

---@return any
function Methods:getUserData() end

---@return boolean
function Methods:isDestroyed() end

---@return boolean
function Methods:isEnabled() end

---@param enabled boolean
function Methods:setEnabled(enabled) end

---@param priority number
function Methods:setPriority(priority) end

---@param data any
function Methods:setUserData(data) end
