---@meta

---@class luasql.Driver
---@field _COPYRIGHT string
---@field _DESCRIPTION string
---@field _VERSION string

---@alias luasql.Parameter string|number|boolean|nil

---@class luasql.Cursor
local Cursor = {}

---@return string[]
function Cursor:getcolnames() end

---@return string[]
function Cursor:getcoltypes() end

---@overload fun(self: luasql.Cursor): ...any
---@overload fun(self: luasql.Cursor, row: table, mode: 'a'): { [string]: any }?
---@overload fun(self: luasql.Cursor, row: table, mode?: 'n'): any[]?
---@overload fun(self: luasql.Cursor, row: table, mode: 'an'|'na'): { [string|integer]: any }?
function Cursor:fetch(row, mode) end

---@return boolean,string?
function Cursor:close() end
