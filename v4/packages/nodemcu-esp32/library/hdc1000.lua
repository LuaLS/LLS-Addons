---@meta HDC1000

---@class HDC1000
HDC1000 = {}

---@param sda integer
---@param scl integer
---@param drdyn integer|false
function HDC1000.init(sda, scl, drdyn) end

---@param address? integer
---@param resolution? integer
---@param heater? integer
function HDC1000.config(address, resolution, heater) end

---@return number
function HDC1000.getTemp() end

---@return number
function HDC1000.getHumi() end

---@return boolean
function HDC1000.batteryDead() end

return HDC1000
