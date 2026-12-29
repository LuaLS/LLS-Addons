---@meta ds18b20

---@class ds18b20
---@field pin integer
---@field sens? { addr: string, parasite: integer, status: integer }[]
---@field temp table<string, string>
local ds18b20 = {}

---@param callback? fun(values:table<string,string>)
---@param pin? integer
function ds18b20:readTemp(callback, pin) end

function ds18b20:conversion() end

---@return 0?
function ds18b20:readout() end

return ds18b20
