---@meta

---@class LockedMaterial
local Methods = {}

function Methods:destroy() end

---@param x number
---@param y number
---@return Color
function Methods:getColor(x, y) end

---@param key string
---@return number?
function Methods:getFloat(key) end

---@return number
function Methods:getHeight() end

---@param key string
---@return number?
function Methods:getInt(key) end

---@return table
function Methods:getKeyValues() end

---@param key string
---@return VMatrix?
function Methods:getMatrix(key) end

---@return string
function Methods:getName() end

---@return string
function Methods:getShader() end

---@param key string
---@return string?
function Methods:getString(key) end

---@param key string
---@return string?
function Methods:getTexture(key) end

---@param key string
---@return Vector?
function Methods:getVector(key) end

---@param key string
---@return Vector?
function Methods:getVectorLinear(key) end

---@return number
function Methods:getWidth() end
