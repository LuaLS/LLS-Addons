---@meta skynet.datasheet.dump

---@class(local) Codec
---@field dump fun(root: table): string
---@field undump fun(v: string): (table, table)
---@field diff fun(last: string, current: string): string
local dump = {}

return dump
