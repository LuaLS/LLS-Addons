---@meta sproto.core

---@overload fun(data: string): string
---@overload fun(data: userdata, size: integer): string
local function transform(data, size) end

---@overload fun(st: userdata, data: string, target?: table): (table, integer)
---@overload fun(st: userdata, data: userdata, size: integer, target?: table): (table, integer)
local function decode(st, data, ...) end

---@overload fun(sp: userdata, name: string): (integer?, userdata?, userdata?)
---@overload fun(sp: userdata, tag: integer): (string?, userdata?, userdata?)
local function protocol(sp, key) end

---@class(local) Core
---@field newproto fun(bin: string): userdata?
---@field deleteproto fun(sp: userdata)
---@field dumpproto fun(sp: userdata)
---@field querytype fun(sp: userdata, typename: string): userdata?
---@field encode fun(st: userdata, tbl: table?): string
---@field decode $decode
---@field protocol $protocol
---@field loadproto fun(index?: integer): userdata
---@field saveproto fun(sp: userdata, index?: integer)
---@field default fun(st: userdata): table
---@field pack $transform
---@field unpack $transform
local core = {}

return core
