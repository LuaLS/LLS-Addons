---@meta skynet.cluster

---@import 'skynet.snax' { Proxy }

---@class(local) Cluster
---@field get_sender fun(node: string): integer?
---@field call fun(node: string, address: integer|string, ...: any): (...any)
---@field send fun(node: string, address: integer|string, ...: any)
---@field open fun(port: integer|string, maxclient?: integer): (string, integer)
---@field reload fun(config?: table<string, string|boolean>)
---@field proxy fun(node: string, name?: string|integer): integer
---@field snax fun(node: string, name: string, address?: integer): Proxy
---@field register fun(name: string, addr?: integer)
---@field unregister fun(name: string)
---@field query fun(node: string, name: string): integer?
local cluster = {}

return cluster
