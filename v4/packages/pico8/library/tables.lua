---@meta

---@generic T
---@param list T[]
---@param (readonly) value T
---@param index? number
---@writes list[]: T
---@return T
function add(list, value, index) end

---@generic T
---@param list T[]
---@param value T
---@return T?
function del(list, value) end

---@generic T
---@param list T[]
---@param index? number
---@return T?
function deli(list, index) end

---@param list table
---@param value? any
---@return number
function count(list, value) end

---@generic T
---@param list T[]
---@return fun():T?
function all(list) end

---@generic T
---@param list T[]
---@param callback fun(value:T)
function foreach(list, callback) end

---@generic ...T
---@param (readonly) ...T any
---@return T & { n: integer }
---@nodiscard
function pack(...) end

---@generic T: any[], I: integer = 1, J: integer = nil
---@param (readonly) list T
---@param first? I
---@param last? J
---@return ...Lua.Unpack<T, I, J>
function unpack(list, first, last) end
