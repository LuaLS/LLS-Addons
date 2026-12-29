---@meta bh1750

---@class bh1750
bh1750 = {}

---@param sda integer
---@param scl integer
function bh1750.init(sda, scl) end

function bh1750.read() end

---@return number?
function bh1750.getlux() end

return bh1750
