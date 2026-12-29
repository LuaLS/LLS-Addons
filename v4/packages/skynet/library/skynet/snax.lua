---@meta skynet.snax

---@class(local) Interface
---@field name string
---@field accept table<string, integer>
---@field response table<string, integer>
---@field system table<string, integer>

---@class(local) Proxy
---@field handle integer
---@field type string
---@field post table<string, fun(...: any)>
---@field req table<string, fun(...: any): (...any)>

---@class(local) Snax
---@field interface fun(name: string): Interface
---@field rawnewservice fun(name: string, ...: any): integer
---@field bind fun(handle: integer, type: string): Proxy
---@field newservice fun(name: string, ...: any): Proxy
---@field uniqueservice fun(name: string, ...: any): Proxy
---@field globalservice fun(name: string, ...: any): Proxy
---@field queryservice fun(name: string): Proxy
---@field queryglobal fun(name: string): Proxy
---@field kill fun(obj: Proxy, ...: any)
---@field self fun(): Proxy
---@field exit fun(...: any)
---@field hotfix fun(obj: Proxy, source: string, ...: any): (...any)
---@field printf fun(fmt: string, ...: any)
---@field profile_info fun(obj: Proxy): table
local snax = {}

return snax
