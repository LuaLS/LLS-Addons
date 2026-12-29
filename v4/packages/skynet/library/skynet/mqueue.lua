---@meta skynet.mqueue

---@class(local) MessageQueue
---@field register fun(f: function)
---@field call fun(addr: string|integer, ...: any): (...any)
---@field send fun(addr: string|integer, ...: any): integer|false|nil
---@field size fun(): integer
local mqueue = {}

return mqueue
