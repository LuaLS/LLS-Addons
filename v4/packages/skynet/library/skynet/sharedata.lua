---@meta skynet.sharedata

---@class(local) SharedData
---@field query fun(name: string): table
---@field new fun(name: string, v: table|string, ...: any)
---@field update fun(name: string, v: table|string, ...: any)
---@field delete fun(name: string)
---@field flush fun()
---@field deepcopy fun(name: string, ...: any): any
local sharedata = {}

return sharedata
