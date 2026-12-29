---@meta skynet.dns

---@class(local) Dns
---@field DEFAULT_HOSTS string
---@field DEFAULT_RESOLV_CONF string
---@field server fun(server: string, port?: integer)
---@field flush fun()
---@field resolve fun(name: string, ipv6?: boolean): (string?, string[]|string|nil)
local dns = {}

return dns
