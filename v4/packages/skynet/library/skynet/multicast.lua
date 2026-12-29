---@meta skynet.multicast

---@class multicastchannel
---@field channel integer
---@field delete fun(self: multicastchannel)
---@field publish fun(self: multicastchannel, ...: any)
---@field subscribe fun(self: multicastchannel)
---@field unsubscribe fun(self: multicastchannel)

---@class(local) Options
---@field channel? integer
---@field pack? fun(...: any): (userdata, integer)
---@field unpack? fun(msg: userdata, sz: integer): (...any)
---@field dispatch? fun(self: multicastchannel, source: integer, ...: any)

---@class(local) Multicast
---@field new fun(conf?: Options): multicastchannel
local multicast = {}

return multicast
