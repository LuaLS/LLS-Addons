---@meta skynet.memory

---@class(local) Memory
---@field total fun(): integer
---@field block fun(): integer
---@field dumpinfo fun(opts?: string)
---@field jestat fun(): table<string, integer>
---@field mallctl fun(name: string): integer
---@field dump fun()
---@field info fun(): table<integer, integer>
---@field current fun(): integer
---@field dumpheap fun()
---@field profactive fun(active?: boolean): boolean
local memory = {}

return memory
