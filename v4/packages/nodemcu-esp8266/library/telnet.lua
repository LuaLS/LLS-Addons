---@meta

--=== telnet ===

---@class telnet
---@field svr? server
local telnet = {}

---Open a telnet server based on the provided parameters.
---@param ssid? string
---@param pwd? string
---@param port? integer @Defaults to 23.
---@return nil
function telnet:open(ssid, pwd, port) end

---Close a telnet server and release all resources.
---@return nil
function telnet:close() end

return telnet
