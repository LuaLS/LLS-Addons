---@meta

local class = require("pl.class")

---# Class [`pl.OrderedMap`](https://lunarmodules.github.io/Penlight/classes/pl.OrderedMap.html)
---
---`OrderedMap`, a `Map` which preserves ordering.
---
---Derived from [`pl.Map`](https://lunarmodules.github.io/Penlight/classes/pl.Map.html#).
---
---Dependencies:
--- [`pl.utils`](https://lunarmodules.github.io/Penlight/libraries/pl.utils.html#),
--- [`pl.tablex`](https://lunarmodules.github.io/Penlight/libraries/pl.tablex.html#),
--- [`pl.class`](https://lunarmodules.github.io/Penlight/libraries/pl.class.html#),
--- [`pl.List`](https://lunarmodules.github.io/Penlight/classes/pl.List.html#),
--- [`pl.Map`](https://lunarmodules.github.io/Penlight/classes/pl.Map.html#)
---@class pl.OrderedMap<K = any, V = any> : pl.Map<K, V>
local OrderedMap = {}

---construct an `OrderedMap`. Will throw an error if the argument is bad.
---@param (mutable) self pl.OrderedMap<K, V>
---@param t? { [K]: V }|{ [K]: V }[]|pl.OrderedMap<K, V> -- optional initialization table, same as for `OrderedMap:update`
function OrderedMap:_init(t) end

--[[@@@ alias(transparent, local) UpdateInput<A, K, V, Plain = { [K]: V }, Pairs = { [K]: V }[], Map = pl.Map<K, V>>
    if A:valueType() ~= 'table' then return Map end
    return A:get(1) and Pairs or Plain
]]

---update an `OrderedMap` using a table. If the table is itself an
---`OrderedMap`, then its entries will be appended. if it is a table of the
---form `{{key1 = val1}, {key2 = val2}, ...}` these will be appended.
---@generic A
---@param (mutable) self pl.OrderedMap<K, V>
---@param t A & UpdateInput<A, K, V>
---@return pl.OrderedMap<K, V>? self -- the map, or `nil` in case of error
---@return string? error_message -- the error message
function OrderedMap:update(t) end

---set the key's value. This key will be appended at the end of the map.
---
---If the value is nil, then the key is removed.
---@param (mutable) self pl.OrderedMap<K, V>
---@param key K -- the key
---@param val V? -- the value
---@return pl.OrderedMap<K, V> self -- the map
function OrderedMap:set(key, val) end

OrderedMap.__newindex = OrderedMap.set

---insert a key/value pair before a given position. Note: if the map already
---contains the key, then this effectively moves the item to the new position
---by first removing at the old position. Has no effect if the key does not
---exist and val is `nil`
---@param (mutable) self pl.OrderedMap<K, V>
---@param pos integer -- a position starting at 1
---@param key K -- the key
---@param val? V -- the value; if `nil` use the old value
---@return pl.OrderedMap<K, V> self
function OrderedMap:insert(pos, key, val) end

---return the keys in order. (Not a copy!)
---@param self pl.OrderedMap<K, V>
---@return pl.List<K>
---@nodiscard
function OrderedMap:keys() end

---return the values in order. this is relatively expensive.
---@param self pl.OrderedMap<K, V>
---@return pl.List<V>
---@nodiscard
function OrderedMap:values() end

---sort the keys.
---@param (mutable) self pl.OrderedMap<K, V>
---@param cmp? fun(key1: K, key2: K): boolean -- a comparison function as for `table.sort`
---@return pl.OrderedMap<K, V> self
function OrderedMap:sort(cmp) end

---iterate over key-value pairs in order.
---@param self pl.OrderedMap<K, V>
---@return fun(): (K, V)
---@nodiscard
function OrderedMap:iter() end

---iterate over an ordered map (5.2).
OrderedMap.__pairs = OrderedMap.iter

---string representation of an ordered map.
---@param self pl.OrderedMap<K, V>
---@return string
---@nodiscard
function OrderedMap:__tostring() end

--[[@@@ alias(transparent, local) FromPairs<K, V, Skip = never, Items = pl.OrderedMap<pl.List.Of<K>[1], pl.List.Of<V>[1]>>
    if K:valueType() == 'never' or K:valueType() == 'any' then return Skip end
    return Items
]]

--[[@@@ alias(transparent, local) FromTable<K, V, Empty = pl.OrderedMap<K, any>, Items = pl.OrderedMap<pl.List.Of<K>[1], pl.List.Of<V - nil>[1]>, Skip = never>
    if V:valueType() == 'any' then return Empty end
    local pairs = false
    K:every(function (key)
        if key:literal() == 1
        or key:valueType() == 'integer' and not key:literal() and V:valueType() == 'table' then
            pairs = true
        end
        return key
    end)
    return pairs and Skip or Items
]]

---@class pl.OrderedMap.Class : pl.Class<never>, pl.OrderedMap
---@overload fun(): pl.OrderedMap
---@overload fun<K = never, V = never>(t: { [K]: V }[]): FromPairs<K, V>
---@overload fun<K, V>(t?: { [K]: V }): FromTable<K, V>
local OrderedMapClass = {}

return OrderedMapClass
