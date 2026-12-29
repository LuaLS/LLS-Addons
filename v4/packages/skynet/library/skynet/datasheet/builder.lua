---@meta skynet.datasheet.builder

---@class(local) Builder
---@field new fun(name: string, v: table|string)
---@field update fun(name: string, v: table|string)
---@field compile fun(v: table): string
local builder = {}

return builder
