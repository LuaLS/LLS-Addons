local class = require("pl.class")

---@meta
--[[@@@ alias(transparent, local) FromArray<T, Items = pl.Set<pl.List.Of<T>[1]>, Skip = never>
    local optional = false
    T:every(function (item)
        if item:valueType() == 'nil' then optional = true end
        return item
    end)
    if optional or T:valueType() == 'never' then return Skip end
    return Items
]]

--[[@@@ alias(transparent, local) SetFromSequence<A, Result = pl.Set, Skip = never, Present = pl.Set<pl.List.Of<A[1] - nil>[1]>>
    if A:valueType() ~= 'table' and A:valueType() ~= 'pl.List' then return Skip end
    local first = A:get(1)
    if not first or first:valueType() == 'nil' then return Result end
    local optional = false
    first:every(function (item)
        if item:valueType() == 'nil' then optional = true end
        return item
    end)
    if optional then return Present end
    return Skip
]]

---# Class [`pl.Set`](https://lunarmodules.github.io/Penlight/classes/pl.Set.html)
---
---A Set class.
---
---```lua
---> Set = require 'pl.Set'
---> = Set{'one', 'two'} == Set{'two', 'one'}
---true
---> fruit = Set{'apple', 'banana', 'orange'}
---> = fruit['banana']
---true
---> = fruit['hazelnut']
---nil
---> colours = Set{'red', 'orange', 'green', 'blue'}
---> = fruit, colours
---[apple,orange,banana]   [blue,green,orange,red]
---> = fruit+colours
---[blue,green,apple,red,orange,banana]
---> = fruit*colours
---[orange]
---> more_fruits = fruit + 'apricot'
---> = more_fruits, fruit
---[banana,apricot,apple,orange]    [banana,apple,orange]
---```
---
---Dependencies:
---
--- [`pl.utils`](https://lunarmodules.github.io/Penlight/libraries/pl.utils.html#),
--- [`pl.tablex`](https://lunarmodules.github.io/Penlight/libraries/pl.tablex.html#),
--- [`pl.class`](https://lunarmodules.github.io/Penlight/libraries/pl.class.html#),
--- [`pl.Map`](https://lunarmodules.github.io/Penlight/classes/pl.Map.html#),
--- ([`pl.List`](https://lunarmodules.github.io/Penlight/classes/pl.List.html#) if `__tostring` is used)
---@class pl.Set.Class : pl.Class<never>, pl.Map
---@overload fun(): pl.Set
---@overload fun(t: nil): pl.Set
---@overload fun<T>(t: pl.Set<T>): pl.Set<T>
---@overload fun<K, V>(t: pl.Map<K, V>): pl.Set<K>
---@overload fun<A = never>(t: A & {}): SetFromSequence<A>
---@overload fun<T = never>(t: T[]): FromArray<T>
local Set = {}

---@class pl.Set<T = any>
---@field [T] true?
---@operator add(pl.Set<T>): pl.Set<T>
---@operator add(T): pl.Set<T>
---@operator add(any): pl.Set
---@operator mul(pl.Set<T>): pl.Set<T>
---@operator mul(pl.Set): pl.Set<T>
---@operator sub(any): pl.Set<T>
---@operator pow(pl.Set<T>): pl.Set<T>
---@operator pow(pl.Set): pl.Set
---@operator len: integer

---create a set.
---@generic T
---@param self pl.Set<T>
---@param t? T[]|pl.Set<T>|pl.Map<T, any> -- may be a Set, Map or list-like table.
function Set:_init(t) end

---get a list of the values in a set.
---@generic T
---@param self pl.Set<T>
---@return pl.List<T> -- a list
---@nodiscard
function Set.values(self) end

---@generic T, U
---@param self pl.Set<T>
---@param fn fun(val: T, ...: any): U
---@param ... any
---@return pl.Set<pl.List.Of<U>[1]>
---@nodiscard
function Set.map(self, fn, ...) end

---map a function over the values of a set.
---@generic T
---@param self pl.Set<T>
---@param fn pl.OpString -- a function
---@param ... any -- extra arguments to pass to the function.
---@return pl.Set -- a new set
---@nodiscard
function Set.map(self, fn, ...) end

---union of two sets (also `+`).
---@generic T, U
---@param self pl.Set<T>
---@param set pl.Set<U> -- another set
---@return pl.Set<T | U> -- a new set
---@nodiscard
function Set.union(self, set) end

---intersection of two sets (also `*`).
---@generic T
---@param self pl.Set<T>
---@param set pl.Set -- another set
---@return pl.Set<T> -- a new set
---@nodiscard
---
---Usage:
---
---```lua
---> s = Set{10, 20, 30}
---> t = Set{20, 30, 40}
---> = t
---[20,30,40]
---> = Set.intersection(s, t)
---[30,20]
---> = s*t
---[30,20]
---```
function Set.intersection(self, set) end

---a new set with elements in *either* one set *or* other but not both (also `^`).
---@generic T, U
---@param self pl.Set<T>
---@param set pl.Set<U> -- another set
---@return pl.Set<T | U> -- a new set
function Set.symmetric_difference(self, set) end

---new set with elements in the set that are not in the other (also `-`).
---@generic T
---@param self pl.Set<T>
---@param set pl.Set -- another set
---@return pl.Set<T> -- a new set
---@nodiscard
function Set.difference(self, set) end

---is the first set a subset of the second (also `<`)?
---@generic T
---@param self pl.Set<T>
---@param set pl.Set -- another set
---@return boolean
---@nodiscard
function Set.issubset(self, set) end

---is the set empty?
---@generic T
---@param self pl.Set<T>
---@return boolean
---@nodiscard
function Set.isempty(self) end

---are the sets disjoint (no elements in common)? Uses naive definition, i.e.
---that intersection is empty
---@generic T
---@param self pl.Set<T>
---@param set pl.Set -- another set
---@return boolean
---@nodiscard
function Set.isdisjoint(self, set) end

---size of this set (also `#` for 5.2).
---@generic T
---@param self pl.Set<T>
---@return integer size
---@nodiscard
function Set.len(self) end

---string representation of a set.
---@generic T
---@param self pl.Set<T>
---@return string
---@nodiscard
function Set.__tostring(self) end

---union of sets.
---@generic T, U
---@param self pl.Set<T>
---@param set pl.Set<U> | U
---@return pl.Set<T | U>
---@nodiscard
function Set.__add(self, set) end

---intersection of sets.
---@generic T
---@param self pl.Set<T>
---@param set pl.Set
---@return pl.Set<T>
---@nodiscard
function Set.__mul(self, set) end

---difference of sets.
---@generic T
---@param self pl.Set<T>
---@param set any
---@return pl.Set<T>
---@nodiscard
function Set.__sub(self, set) end

---symmetric difference of sets.
---@generic T, U
---@param self pl.Set<T>
---@param set pl.Set<U>
---@return pl.Set<T | U>
---@nodiscard
function Set.__pow(self, set) end

---first set subset of second?
---@generic T
---@param self pl.Set<T>
---@param set pl.Set
---@return boolean
---@nodiscard
function Set.__lt(self, set) end

---cardinality of set (5.2).
---@generic T
---@param self pl.Set<T>
---@return integer
---@nodiscard
function Set.__len(self, set) end

---equality between sets.
---@generic T
---@param self pl.Set<T>
---@param set pl.Set
---@return boolean
---@nodiscard
function Set.__eq(self, set) end

return Set
