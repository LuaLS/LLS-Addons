---@meta

---@class ccTweaked.Vector
---@field x number
---@field y number
---@field z number
---@operator add(ccTweaked.Vector): ccTweaked.Vector
---@operator sub(ccTweaked.Vector): ccTweaked.Vector
---@operator mul(number): ccTweaked.Vector
---@operator div(number): ccTweaked.Vector
---@operator unm: ccTweaked.Vector
local Vector = {}

---@param other ccTweaked.Vector
---@return ccTweaked.Vector
function Vector:add(other) end

---@param other ccTweaked.Vector
---@return ccTweaked.Vector
function Vector:sub(other) end

---@param scale number
---@return ccTweaked.Vector
function Vector:mul(scale) end

---@param scale number
---@return ccTweaked.Vector
function Vector:div(scale) end

---@return ccTweaked.Vector
function Vector:unm() end

---@param other ccTweaked.Vector
---@return number
function Vector:dot(other) end

---@param other ccTweaked.Vector
---@return ccTweaked.Vector
function Vector:cross(other) end

---@return number
function Vector:length() end

---@return ccTweaked.Vector
function Vector:normalize() end

---@param tolerance? number
---@return ccTweaked.Vector
function Vector:round(tolerance) end

---@return string
function Vector:tostring() end

---@param other ccTweaked.Vector
---@return boolean
function Vector:equals(other) end

vector = {}

---@param x? number
---@param y? number
---@param z? number
---@return ccTweaked.Vector
function vector.new(x, y, z) end
