---@meta

---@overload fun<T: truly, ...R>((readonly) value: T, (readonly) ...R): (T, ...R)
---@overload fun(value: falsy, (readonly) message?: any, (readonly) ...): never
---@narrow value
function assert(value, ...) end

---@overload fun(value: nil): 'nil'
---@overload fun(value: boolean): 'boolean'
---@overload fun(value: number): 'number'
---@overload fun(value: string): 'string'
---@overload fun((readonly) value: table): 'table'
---@overload fun(value: function): 'function'
---@overload fun(value: thread): 'thread'
---@overload fun(value: userdata): 'userdata'
---@nodiscard
function type(value) end

---@param (readonly) value any
---@return table?
---@nodiscard
function getmetatable(value) end

---@generic T: table, M: table|nil, V
---@overload fun<K>(tbl: T, (readonly) meta: { __index: fun(self: T, key: K): V }): Lua.WithFallback<T, { [K]: V }>
---@param tbl T
---@param (readonly) meta M
---@return Lua.WithFallback<T, M['__index']>
function setmetatable(tbl, meta) end

---@param (readonly) a any
---@param (readonly) b any
---@return boolean
---@nodiscard
function rawequal(a, b) end

---@generic T: table|string
---@param (readonly) value T
---@return Lua.ByteLength<T>
---@nodiscard
function rawlen(value) end

---@generic T: table, K
---@param (readonly) tbl T
---@param (readonly) key K
---@reads tbl[K]
---@return Lua.RawMember<T, K>
---@nodiscard
function rawget(tbl, key) end

---@generic T: table, K, V
---@param tbl T
---@param (readonly) key K
---@param (readonly) value V
---@writes tbl[K]: V
---@return T
function rawset(tbl, key, value) end

---@generic I: integer, ...T
---@overload fun(index: '#', (readonly) ...): integer
---@param index I
---@param (readonly) ...T any
---@return ...Lua.Select<I, T>
---@nodiscard
function select(index, ...) end

---@generic T: table
---@param (readonly) tbl T
---@return fun<K, V>((readonly) values: table<K, V>, (readonly) index?: K): (K, V - nil)
---@return T
---@return nil
function pairs(tbl) end

---@generic T: table
---@param (readonly) tbl T
---@return fun<V>((readonly) values: V[], index?: integer): (integer, V - nil)
---@return T
---@return integer
function ipairs(tbl) end

---@generic K, V
---@param (readonly) tbl table<K, V>
---@param (readonly) key? K
---@return ...([K, V - nil] | [nil])
---@nodiscard
function next(tbl, key) end

---@generic V
---@param (readonly) tbl V[]
---@param index? integer
---@return ...([integer, V - nil] | [nil])
---@nodiscard
function inext(tbl, index) end
