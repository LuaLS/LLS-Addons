---@meta

---@class Vehicle: Entity
local Methods = {}

---@param yaw number
---@param dist number
---@return Vector?
function Methods:checkExitPoint(yaw, dist) end

function Methods:ejectDriver() end

---@return number
function Methods:getCameraDistance() end

---@return Player
function Methods:getDriver() end

---@return number
function Methods:getHLSpeed() end

---@param n number
---@return Player
function Methods:getPassenger(n) end

---@return number
function Methods:getSpeed() end

---@return boolean
function Methods:getThirdPersonMode() end

---@param role? number
---@return Vector, Angle, number
function Methods:getVehicleViewPosition(role) end

function Methods:killDriver() end

function Methods:lock() end

---@param distance number
function Methods:setCameraDistance(distance) end

---@param thirdPerson boolean
function Methods:setThirdPersonMode(thirdPerson) end

---@param class? string
function Methods:stripDriver(class) end

function Methods:unlock() end

---@param enabled boolean
---@param key? number
function Methods:useEnable(enabled, key) end
