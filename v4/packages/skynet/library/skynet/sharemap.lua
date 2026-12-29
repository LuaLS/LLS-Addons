---@meta skynet.sharemap

---@class(local) Writer
---@field [string] any
---@field commit fun(self: Writer)
---@field copy fun(self: Writer): userdata

---@class(local) Reader
---@field [string] any
---@field update fun(self: Reader): (boolean, table?, integer?)

---@class(local) SharedMap
---@field register fun(protofile: string)
---@field writer fun(typename: string, obj?: table): Writer
---@field reader fun(typename: string, stmcpy: userdata): Reader
---@field commit fun(self: Writer)
---@field copy fun(self: Writer): userdata
---@field update fun(self: Reader): (boolean, table?, integer?)
local sharemap = {}

return sharemap
