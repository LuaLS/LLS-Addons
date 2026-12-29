---@meta yeelink_lib

--=== yeelink ===

---@class yeelink
yeelink_lib = {}

---Initializes Yeelink client.
---@param device string|number
---@param sensor string|number
---@param apikey string
---@return string|false @IP address of api.yeelink.net, if not obtained then `false`
function yeelink_lib.init(device, sensor, apikey) end

---Function to check DNS resolution of\
---api.yeelink.net status.
---@return string|nil @"IP address of api.yeelink.net  \n or `nil` when name resolution failed."
---@nodiscard
function yeelink_lib.getDNS() end

---Send data to Yeelink Sever.
---@param datapoint any @Data to send to Yeelink API
---@return nil
function yeelink_lib.update(datapoint) end

return yeelink_lib
