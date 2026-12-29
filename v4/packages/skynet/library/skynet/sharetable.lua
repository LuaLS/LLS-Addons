---@meta skynet.sharetable

---@class(local) SharedTables
---@field address integer
---@field loadfile fun(filename: string, ...: any)
---@field loadstring fun(filename: string, source: string, ...: any)
---@field loadtable fun(filename: string, tbl: table)
---@field query fun(filename: string): table?
---@field queryall fun(filenamelist?: string[]): table<string, table>
---@field update fun(...: string)
local sharetable = {}

return sharetable
