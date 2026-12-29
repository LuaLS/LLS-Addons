---@meta snax.gateserver

---@class(local) Handler
---@field connect fun(fd: integer, addr: string)
---@field message fun(fd: integer, msg: userdata, sz: integer)
---@field open? fun(source: integer, conf: table): (...any)
---@field disconnect? fun(fd: integer)
---@field error? fun(fd: integer, msg: string)
---@field warning? fun(fd: integer, size: integer)
---@field command? fun(cmd: string, address: integer, ...: any): (...any)
---@field embed? boolean

---@class(local) GateServer
---@field openclient fun(fd: integer)
---@field closeclient fun(fd: integer)
---@field start fun(handler: Handler)
local gateserver = {}

return gateserver
