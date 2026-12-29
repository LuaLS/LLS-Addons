local class = require("pl.class")

---@meta
---# Class [`pl.MultiMap`](https://lunarmodules.github.io/Penlight/classes/pl.MultiMap.html)
---
---`MultiMap`, a `Map` which has multiple values per key.
---
---Derived from [`pl.Map`](https://lunarmodules.github.io/Penlight/classes/pl.Map.html#).
---
---Dependencies:
--- [`pl.utils`](https://lunarmodules.github.io/Penlight/libraries/pl.utils.html#),
--- [`pl.class`](https://lunarmodules.github.io/Penlight/libraries/pl.class.html#),
--- [`pl.List`](https://lunarmodules.github.io/Penlight/classes/pl.List.html#),
--- [`pl.Map`](https://lunarmodules.github.io/Penlight/classes/pl.Map.html#)
---@class pl.MultiMap<K = any, V = any> : pl.Map<K, pl.List<V>>
local MultiMap = {}

--[[@@@ alias(transparent, local) UpdateInput<A, K, V, Plain = { [K]: V[] }, Map = pl.Map<K, V>>
    return A:valueType() == 'table' and Plain or Map
]]

---update a MultiMap using a table.
---@generic A
---@param (mutable) self pl.MultiMap<K, V>
---@param t A & UpdateInput<A, K, V> -- either a Multimap or a map-like table.
function MultiMap:update(t) end

---add a new value to a key.  Setting a `nil` value removes the key.
---@param (mutable) self pl.MultiMap<K, V>
---@param key K -- the key
---@param val V? -- the value
function MultiMap:set(key, val) end

--[[@@@ alias(transparent, local) FromLists<K, V, Empty = pl.MultiMap<pl.List.Of<K>[1], any>, Items = pl.MultiMap<pl.List.Of<K>[1], pl.List.Of<V>[1]>>
    if V:valueType() ~= 'never' then return Items end
    local empty = K:valueType() == 'any'
    K:every(function (key)
        if key:literal() ~= nil then empty = true end
        return key
    end)
    return empty and Empty or V
]]

---@class pl.MultiMap.Class : pl.Class<never>, pl.MultiMap
---@overload fun(): pl.MultiMap
---@overload fun<K, V>(t?: pl.Map<K, V>): pl.MultiMap<K, V>
---@overload fun<K, V = never>(t: { [K]: V[] }): FromLists<K, V>
local MultiMapClass = {}

return MultiMapClass
