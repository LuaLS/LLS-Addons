---@meta luassert.spy

---@import 'luassert.util' { Invocation, Arguments }

---@class luassert.spy
---@overload fun(...: any): (...any)
---@field callback function|table
---@field calls Invocation[]
---@field returnvals Invocation[]
---@field target_table? table
---@field target_key? any
---@field reverted? boolean
---@field clear fun(self: luassert.spy): luassert.spy
---@field revert fun(self: luassert.spy): function|table|nil
---@field called fun(self: luassert.spy, times?: integer, compare?: fun(count: integer, expected: integer): boolean): (boolean, integer)
---@field called_with fun(self: luassert.spy, args: table): (boolean, Arguments?)
---@field returned_with fun(self: luassert.spy, args: table): (boolean, Arguments?)

---@class(local) Spies
---@overload fun(callback?: function|table): luassert.spy
---@field new fun(callback?: function|table): luassert.spy
---@field on fun(target: table, key: any): luassert.spy
---@field is_spy fun(value: any): boolean
local spies = {}

return spies
