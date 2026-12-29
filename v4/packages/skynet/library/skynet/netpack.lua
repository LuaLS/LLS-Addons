---@meta skynet.netpack

---@alias(local) Event 'data'|'more'|'error'|'open'|'close'|'warning'|'init'

---@class(local) Netpack
---@field pop fun(queue: userdata?): (integer?, userdata?, integer?)
---@field pack fun(data: string|userdata, size?: integer): (userdata, integer)
---@field clear fun(queue: userdata?)
---@field tostring fun(data: userdata, size: integer): string
---@field filter fun(queue: userdata?, msg: userdata, size: integer): (userdata?, Event?, integer?, string|integer|userdata|nil, integer?)
local netpack = {}

return netpack
