---@meta

---@class RandomGenerator: Object
local Methods = {}

---@return number, number
function Methods:getSeed() end

---@return string
function Methods:getState() end

---@overload fun(high: number): number
---@overload fun(low: number, high: number): number
---@return number
function Methods:random() end

---@param sigma? number
---@param mu? number
---@return number
function Methods:randomNormal(sigma, mu) end

---@overload fun(low: number, high: number)
---@param seed number
function Methods:setSeed(seed) end

---@param state string
function Methods:setState(state) end
