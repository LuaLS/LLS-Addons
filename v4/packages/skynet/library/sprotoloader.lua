---@meta sprotoloader

---@import 'sproto' { Schema }

---@class(local) Loader
---@field register fun(filename: string, index?: integer)
---@field save fun(bin: string, index?: integer)
---@field load fun(index?: integer): Schema
local sprotoloader = {}

return sprotoloader
