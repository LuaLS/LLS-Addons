---@meta lm92

---@class lm92
lm92 = {}

---@param sda integer
---@param scl integer
---@param address integer
function lm92.init(sda, scl, address) end

---@return number
function lm92.getTemperature() end

function lm92.shutdown() end

function lm92.wakeup() end

---@param temperature number
function lm92.setThyst(temperature) end

---@param temperature number
function lm92.setTcrit(temperature) end

---@param temperature number
function lm92.setTlow(temperature) end

---@param temperature number
function lm92.setThigh(temperature) end

---@return number
function lm92.getThyst() end

---@return number
function lm92.getTcrit() end

---@return number
function lm92.getTlow() end

---@return number
function lm92.getThigh() end

return lm92
