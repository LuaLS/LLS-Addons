---@meta skynet.service

---@class(local) Service
---@field new fun(name: string, mainfunc: function, ...: any): integer
---@field close fun(name: string): boolean
---@field query fun(name: string): integer
local service = {}

return service
