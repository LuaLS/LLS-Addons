"""Sandbox globals use LuaLS's standard type operators with host-specific call signatures."""

GLOBALS = {
    'assert': """---@overload fun<T: truly, ...R>((readonly) expression: T, (readonly) ...R): (T, ...R)
---@overload fun(expression: falsy, (readonly) msg?: any, (readonly) ...): never
---@narrow expression""",
    'error': """---@param msg any
---@param level? integer
---@return never""",
    'getmetatable': """---@param (readonly) tbl any
---@return table?""",
    'ipairs': """---@generic T:table
---@param (readonly) tbl T
---@return fun<V>((readonly) values: V[], index?: integer): (integer, V - nil)
---@return T
---@return integer""",
    'next': """---@generic K, V
---@param (readonly) tbl table<K,V>
---@param key? K
---@return ...([K,V - nil]|[nil])""",
    'pairs': """---@generic T:table
---@param (readonly) tbl T
---@return fun<K,V>((readonly) values:table<K,V>, (readonly) key?:K): (K,V - nil)
---@return T
---@return nil""",
    'pcall': """---@overload async[func] fun<...A, ...R>(func: async fun(...A): (...R), ...A): (true,...R)
---@overload async[func] fun<...A>(func: async fun(...A), ...A): (false,any)
---@async func
---@param func async fun(...):...
---@param ... any
---@return boolean
---@return ... any""",
    'rawget': """---@generic T:table, K
---@param (readonly) tbl T
---@param (readonly) key K
---@reads tbl[K]
---@return Lua.RawMember<T,K>""",
    'select': """---@generic I:integer, ...T
---@overload fun(index:'#', (readonly) ...): integer
---@param index I
---@param (readonly) ...T any
---@return ...Lua.Select<I,T>""",
    'setmetatable': """---@generic T:table, M:table|nil
---@overload fun<K,V>(tbl:T, (readonly) meta:{__index:fun(obj:T,key:K):V}): Lua.WithFallback<T,{[K]:V}>
---@param tbl T
---@param (readonly) meta M
---@return Lua.WithFallback<T,M['__index']>""",
    'tonumber': """---@generic T
---@overload fun<S:string,B:integer>(value:S, base:B): Lua.NumberFromText<S,B>
---@param (readonly) value T
---@return Lua.NumberFromText<T>""",
    'unpack': """---@generic T:any[], I:integer = 1, J:integer = nil
---@param (readonly) tbl T
---@param startIndex? I
---@param endIndex? J
---@return ...Lua.Unpack<T,I,J>""",
}

NAMES = {
    'assert': 'expression:any msg?:any ...:any',
    'next': 'tbl:table key?:any',
    'rawget': 'tbl:table key:any',
    'select': 'index:integer ...:any',
    'tonumber': 'value:any',
}
