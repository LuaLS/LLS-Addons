---@meta yeelink_lib

---@class yeelink_lib
yeelink_lib = {}

---@param device string|number
---@param sensor string|number
---@param apikey string
---@return string|false
function yeelink_lib.init(device, sensor, apikey) end

---@return string?
function yeelink_lib.getDNS() end

---@param datapoint any
function yeelink_lib.update(datapoint) end

return yeelink_lib
