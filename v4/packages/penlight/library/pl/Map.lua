local class = require("pl.class")

---@meta
---# Class [`pl.Map`](https://lunarmodules.github.io/Penlight/classes/pl.Map.html)
---
---A Map class.
---
---```lua
---> Map = require 'pl.Map'
---> m = Map{one=1, two=2}
---> m:update {three=3, four=4, two=20}
---> = m == M{one=1, two=20, three=3, four=4}
---true
---```
---
---Dependencies:
--- [`pl.utils`](https://lunarmodules.github.io/Penlight/libraries/pl.utils.html#),
--- [`pl.class`](https://lunarmodules.github.io/Penlight/libraries/pl.class.html#),
--- [`pl.tablex`](https://lunarmodules.github.io/Penlight/libraries/pl.tablex.html#),
--- [`pl.pretty`](https://lunarmodules.github.io/Penlight/libraries/pl.pretty.html#)
---@class pl.Map.Item<K, V>: pl.List<K | V>
---@field [1] K
---@field [2] V

---@class pl.Map<K = any, V = any> : pl.Instance
---@field [K] V?
local Map = {}

---list of keys.
---@param self pl.Map<K, V>
---@return pl.List<K>
---@nodiscard
function Map:keys() end

---list of values.
---@param self pl.Map<K, V>
---@return pl.List<V>
---@nodiscard
function Map:values() end

---return an iterator over all key-value pairs.
---@param self pl.Map<K, V>
---@return fun((readonly) map: pl.Map<K, V>, (readonly) key?: K): (K, V)
---@return pl.Map<K, V>
---@return nil
---@nodiscard
function Map:iter() end

---return a List of all key-value pairs, sorted by the keys.
---@param self pl.Map<K, V>
---@return pl.List<pl.Map.Item<K, V>>
---@nodiscard
function Map:items() end

---set a value in the map if it doesn't exist yet.
---@param (mutable) self pl.Map<K, V>
---@param key K -- the key
---@param default V -- value to set
---@return V -- the value stored in the map (existing value, or the new value)
function Map:setdefault(key, default) end

---size of map. note: this is a relatively expensive operation!
---@param self pl.Map<K, V>
---@return integer
---@nodiscard
function Map:len() end

---put a value into the map. This will remove the key if the value is nil
---@param (mutable) self pl.Map<K, V>
---@param key K -- the key
---@param val V? -- the value
function Map:set(key, val) end

---get a value from the map.
---@param self pl.Map<K, V>
---@param key K -- the key
---@return V? val -- the value, or `nil` if not found.
---@nodiscard
function Map:get(key) end

---get a list of values indexed by a list of keys.
---@param self pl.Map<K, V>
---@param (readonly) keys K[] -- a list-like table of keys
---@return pl.List<V?> values -- a new list
---@nodiscard
function Map:getvalues(keys) end

---update the map using key/value pairs from another table.
---@param (mutable) self pl.Map<K, V>
---@param (readonly) table { [K]: V }
---@return pl.Map<K, V>
function Map:update(table) end

---equality between maps.
---@param self pl.Map<K, V>
---@param m pl.Map -- another map.
---@return boolean
---@nodiscard
function Map:__eq(m) end

---string representation of a map.
---@param self pl.Map<K, V>
---@return string
---@nodiscard
function Map:__tostring() end

--[[@@@ alias(transparent, local) MapFrom<K, V, Empty = pl.Map<K, any>, Typed = pl.Map<K, pl.List.Of<V - nil>[1]>>
    if V:valueType() == 'any' then return Empty end
    return Typed
]]

---@class pl.Map.Class : pl.Class<never>, pl.Map
---@overload fun(): pl.Map
---@overload fun(t: nil): pl.Map
---@overload fun<K, V>(t: { [K]: V }): MapFrom<pl.List.Of<K>[1], V>
local MapClass = {}

return MapClass
