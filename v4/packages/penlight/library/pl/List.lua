---@meta

--[[@@@ alias(transparent) pl.List.Of<E, Items = pl.List<E>, Ints = pl.List<integer>, Numbers = pl.List<number>, Strings = pl.List<string>, Flags = pl.List<boolean>>
    local kind
    E:every(function (item)
        local t = item:valueType()
        if t == 'float' then t = 'number' end
        if not kind or kind == t then
            kind = t
        elseif kind == 'integer' and t == 'number' or kind == 'number' and t == 'integer' then
            kind = 'number'
        else
            kind = 'mixed'
        end
        return item
    end)
    if kind == 'integer' then return Ints end
    if kind == 'number' then return Numbers end
    if kind == 'string' then return Strings end
    if kind == 'boolean' then return Flags end
    return Items
]]

--[[@@@ alias(transparent) pl.List.Mapped<E, Items = pl.List.Of<E>, Filled = pl.List<(E - nil) | false>>
    local missing = false
    E:every(function (item)
        if item:valueType() == 'nil' then missing = true end
        return item
    end)
    return missing and Filled or Items
]]

local class = require("pl.class")

--[[@@@ alias(transparent, local) PartitionKey<K, Keys = pl.List.Of<K - nil>[1], WithNil = Keys | '<nil>'>
    local missing = false
    K:every(function (item)
        if item:valueType() == 'nil' then missing = true end
        return item
    end)
    return missing and WithNil or Keys
]]

---# Class [`pl.List`](https://lunarmodules.github.io/Penlight/classes/pl.List.html)
---
---Python-style list class.
---
---**Please Note:** methods that change the list will return the list. This is
---to allow for method chaining, but please note that `ls = ls:sort()` does not
---mean that a new copy of the list is made. In-place (mutable) methods are
---marked as returning 'the list' in this documentation.
---
---See the Guide for further [discussion](https://lunarmodules.github.io/Penlight/manual/02-arrays.md.html#Python_style_Lists)
---
---See http://www.python.org/doc/current/tut/tut.html, section 5.1
---
---**Note**: The comments before some of the functions are from the Python docs
---and contain Python code.
---
---Written for Lua version Nick Trout 4.0; Redone for Lua 5.1, Steve Donovan.
---
---Dependencies:
--- [`pl.utils`](https://lunarmodules.github.io/Penlight/libraries/pl.utils.html#),
--- [`pl.tablex`](https://lunarmodules.github.io/Penlight/libraries/pl.tablex.html#),
--- [`pl.class`](https://lunarmodules.github.io/Penlight/libraries/pl.class.html#)
---@class pl.List<T = any>: pl.Class<never>, pl.Instance, T[]
---@operator concat(pl.List<T>): pl.List<T>
---@operator concat(table): pl.List<any>
---@overload fun(): pl.List<any>
---@overload fun(t: nil): pl.List<any>
---@overload fun(t: string | Lua.File): pl.List<string>
---@overload fun<E>(t: fun(): E?): pl.List.Of<E>
---@overload fun<E>(t: E[]): pl.List.Of<E>
local List = {}

---Create a new list. Can optionally pass a table; passing another instance of
---`List` will cause a copy to be created; this will return a plain table with
---an appropriate metatable. we pass anything which isn't a simple table to
---`iterate()` to work out an appropriate iterator
---@param self pl.List<T>
---@param t? T[] | string | Lua.File | (fun(): T?) -- An optional list-like table
function List:_init(t) end

---Create a new list. Can optionally pass a table; passing another instance of
---`List` will cause a copy to be created; this will return a plain table with
---an appropriate metatable. we pass anything which isn't a simple table to
---`iterate()` to work out an appropriate iterator
---@overload fun(t?: nil): pl.List<any>
---@overload fun(t: string | Lua.File): pl.List<string>
---@overload fun<E>(t: fun(): E?): pl.List.Of<E>
---@generic E
---@param t E[] -- An optional list-like table
---@return pl.List.Of<E> -- a new List
---@nodiscard
function List.new(t) end

---Make a copy of an existing list. The difference from a plain 'copy
---constructor' is that this returns the actual `List` subtype.
---@param self pl.List<T>
---@return pl.List<T>
---@nodiscard
function List:clone() end

---Add an item to the end of the list.
---@param self pl.List<T>
---@param i T -- An item
---@return pl.List<T> self -- the list
function List:append(i) end

---Extend the list by appending all the items in the given list.
---@param self pl.List<T>
---@param L pl.List<T> -- Another List
---@return pl.List<T> self -- the list
function List:extend(L) end

---Insert an item at a given position. `i` is the index of the element before which to insert.
---@param self pl.List<T>
---@param i integer -- index of element before which to insert
---@param x T -- A data item
---@return pl.List<T> self -- the list
function List:insert(i, x) end

---Insert an item at the beginning of the list.
---@param self pl.List<T>
---@param x T -- a data item
---@return pl.List<T> self -- the list
function List:put(x) end

---Remove an element given its index. (equivalent of Python's del s[i])
---@param self pl.List<T>
---@param i integer -- the index
---@return pl.List<T> self -- the list
function List:remove(i) end

---Remove the first item from the list whose value is given. (This is called
---`remove` in Python; renamed to avoid confusion with `table.remove`) Return
---`nil` if there is no such item.
---@param self pl.List<T>
---@param x T -- A data value
---@return pl.List<T> self -- the list
function List:remove_value(x) end

---Remove the item at the given position in the list, and return it. If no
---index is specified, `a:pop()` returns the last item in the list. The item is
---also removed from the list.
---@param self pl.List<T>
---@param i? integer -- An index
---@return T? -- the item
function List:pop(i) end

---Return the index in the list of the first item whose value is given. Return
---`nil` if there is no such item.
---@param self pl.List<T>
---@param x T -- A data value
---@param idx? integer -- where to start search (default `1`)
---@return integer? -- the index, or nil if not found.
---@nodiscard
function List:index(x, idx) end

---Does this list contain the value?
---@param self pl.List<T>
---@param x T -- A data value
---@return boolean -- true or false
---@nodiscard
function List:contains(x) end

---Return the number of times value appears in the list.
---@param self pl.List<T>
---@param x T -- A data value
---@return integer -- number of times `x` appears
---@nodiscard
function List:count(x) end

---@param self pl.List<T>
---@param cmp? fun(a: T, b: T): boolean
---@return pl.List<T> self
function List:sort(cmp) end

---Sort the items of the list, in place.
---@param self pl.List<T>
---@param cmp? pl.BoolBinOpString -- an optional comparison function (default `'<'`)
---@return pl.List<T> self -- the list
function List:sort(cmp) end

---@param self pl.List<T>
---@param cmp? fun(a: T, b: T): boolean
---@return pl.List<T>
---@nodiscard
function List:sorted(cmp) end

---Return a sorted copy of this list.
---@param self pl.List<T>
---@param cmp? pl.BoolBinOpString -- an optional comparison function (default `'<'`)
---@return pl.List<T> -- a new list
---@nodiscard
function List:sorted(cmp) end

---Reverse the elements of the list, in place.
---@param self pl.List<T>
---@return pl.List<T> self -- the list
function List:reverse() end

---Return the minimum and the maximum value of the list.
---@param self pl.List<T>
---@return number min -- minimum value
---@return number max -- maximum value
---@nodiscard
function List:minmax() end

---Emulate list slicing, like `list[first:last]` in Python. If `first` or
---`last` are negative then they are relative to the end of the list eg.
---`slice(-2)` gives last 2 entries in a list, and `slice(-4, -2)` gives from
----4th to -2nd
---@param self pl.List<T>
---@param first? integer -- start index (default 1)
---@param last? integer -- end index (default #self)
---@return pl.List<T> -- a new List
---@nodiscard
function List:slice(first, last) end

---Empty the list.
---@param (mutable) self pl.List<T>
---@return pl.List<T> self -- the list
function List:clear() end

---Emulate Python's `range(x)` function. Included in List table for tidiness
---@overload fun(start: integer, finish?: integer, incr?: integer): pl.List<integer>
---@param start number -- first value, or the upper bound when finish is omitted
---@param finish? number -- last bound of the range
---@param incr? number -- an increment (may be less than 1) (default `1`)
---@return pl.List<number> -- a List from start .. finish
---@nodiscard
---
---Usage:
---
---```lua
---List.range(0, 3) == List{0, 1, 2, 3}
---
---List.range(4) = List{1, 2, 3, 4}
---
---List.range(5, 1, -1) == List{5, 4, 3, 2, 1}
---```
function List.range(start, finish, incr) end

---`list:len()` is the same as `#list`.
---@param self pl.List<T>
---@return integer
---@nodiscard
function List:len() end

---Remove a subrange of elements. equivalent to `del s[i1:i2]` in Python.
---@param (mutable) self pl.List<T>
---@param i1? integer -- start of range (default 1)
---@param i2? integer -- end of range (default #self)
---@return pl.List<T> self -- the list
function List:chop(i1, i2) end

---Insert a sublist into a list. equivalent to `s[idx:idx] = list` in Python
---@param self pl.List<T>
---@param idx integer -- index
---@param list pl.List<T> -- list to insert
---@return pl.List<T> self -- the list
---
---Usage:
---
---```lua
---l = List{10, 20}
---l:splice(2, {21, 22})
---assert(l == List{10, 21, 22, 20})
---```
function List:splice(idx, list) end

---General slice assignment `s[i1:i2] = seq`.
---@param self pl.List<T>
---@param i1 integer -- start index
---@param i2 integer -- end index
---@param seq pl.List<T> -- a list
---@return pl.List<T> self -- the list
function List:slice_assign(i1, i2, seq) end

---Join the elements of a list using a delimiter. This method uses `tostring`
---on all elements.
---@param self pl.List<T>
---@param delim? string -- a delimiter string, can be empty (default `""`)
---@return string -- a string
---@nodiscard
function List:join(delim) end

---Join a list of strings.
---
---Uses `table.concat` directly.
---@param self pl.List<T>
---@param delim? string -- a delimiter (default `""`)
---@return string -- a string
---@nodiscard
function List:concat(delim) end

---@param self pl.List<T>
---@param fun fun(value: T, ...: any)
---@param ... any
function List:foreach(fun, ...) end

---Call the function on each element of the list.
---@param self pl.List<T>
---@param fun pl.OpString -- a function or callable object
---@param ... any -- optional values to pass to function
function List:foreach(fun, ...) end

---Call the named method on each element of the list.
---@param self pl.List<T>
---@param name string -- the method name
---@param ... any -- optional values to pass to function
function List:foreachm(name, ...) end

---@param self pl.List<T>
---@param fun fun(value: T, arg?: any): boolean
---@param arg? any
---@return pl.List<T>
---@nodiscard
function List:filter(fun, arg) end

---Create a list of all elements which match a function.
---@param self pl.List<T>
---@param fun pl.BoolBinOpString -- a boolean function
---@param arg? any -- optional argument to be passed as second argument of the predicate
---@return pl.List<T> -- a new filtered list.
---@nodiscard
function List:filter(fun, arg) end

---Split a string using a delimiter.
---@param s string -- the string
---@param delim? string -- the delimiter (default spaces)
---@return pl.List<string> -- a List of strings
---@nodiscard
function List.split(s, delim) end

---@param self pl.List<T>
---@generic U
---@param fun fun(value: T, ...: any): U
---@param ... any
---@return pl.List.Mapped<U>
---@nodiscard
function List:map(fun, ...) end

---Apply a function to all elements. Any extra arguments will be passed to the
---function.
---@param self pl.List<T>
---@param fun pl.OpString -- a function of at least one argument
---@param ... any -- arbitrary extra arguments.
---@return pl.List<any> -- a new list: {f(x) for x in self}
---@nodiscard
---
---Usage:
---
---```lua
---List{'one', 'two'}:map(string.upper) == {'ONE', 'TWO'}
---```
function List:map(fun, ...) end

---@param self pl.List<T>
---@generic U
---@param fun fun(value: T, ...: any): U
---@param ... any
---@return pl.List<U> self
function List:transform(fun, ...) end

---Apply a function to all elements, in-place. Any extra arguments are passed
---to the function.
---@param self pl.List<T>
---@param fun pl.OpString -- A function that takes at least one argument
---@param ... any -- arbitrary extra arguments.
---@return pl.List<any> self -- the list.
function List:transform(fun, ...) end

---@param self pl.List<T>
---@generic V, U
---@param fun fun(x: T, y: V, ...: any): U
---@param ls V[]
---@param ... any
---@return pl.List<U>
---@nodiscard
function List:map2(fun, ls, ...) end

---Apply a function to elements of two lists. Any extra arguments will be
---passed to the function
---@param self pl.List<T>
---@param fun pl.BinOpString -- a function of at least two arguments
---@param ls any[] -- another list
---@param ... any -- arbitrary extra arguments.
---@return pl.List<any> -- a new list: `{fun(x, y) for x, y in zip(self, ls)}`
---@nodiscard
function List:map2(fun, ls, ...) end

---apply a named method to all elements. Any extra arguments will be passed to the method.
---@param self pl.List<T>
---@param name string -- name of method
---@param ... any -- extra arguments
---@return pl.List<any> -- a new list of the results
---@nodiscard
function List:mapm(name, ...) end

---@param self pl.List<T>
---@param fun fun(memo: T, val: T): T
---@return T?
---@nodiscard
function List:reduce(fun) end

---'reduce' a list using a binary function.
---@param self pl.List<T>
---@param fun pl.BinOpString -- a function of two arguments
---@return any -- result of the function
---@nodiscard
function List:reduce(fun) end

---@param self pl.List<T>
---@generic K
---@param fun fun(val: T, ...: any): K
---@param ... any
---@return pl.MultiMap<PartitionKey<K>, T>
---@nodiscard
function List:partition(fun, ...) end

---Partition a list using a classifier function. The function may return nil,
---but this will be converted to the string key `"<nil>"`.
---@param self pl.List<T>
---@param fun pl.OpString -- a function of at least one argument
---@param ... any -- will also be passed to the function
---@return pl.MultiMap<any, T> -- a table where the keys are the returned values, and the values are Lists of values where the function returned that key.
---@nodiscard
function List:partition(fun, ...) end

---return an iterator over all values.
---@param self pl.List<T>
---@return fun(): T?
---@nodiscard
function List:iter() end

---Create an iterator over a sequence. This captures the Python concept of
---'sequence'. For tables, iterates over all values with integer indices.
---@generic E
---@overload fun<U>(seq: fun(): U?): (fun(): U?)
---@overload fun(seq: string | Lua.File): (fun(): string?)
---@param seq E[] -- a sequence; a string (over characters), a table, a file object (over lines) or an iterator function
---@return fun(): E?
---@nodiscard
---
---Usage:
---
---```lua
---for x in iterate {1, 10, 22, 55} do io.write(x, ',') end --> 1,10,22,55
---
---for ch in iterate 'help' do io.write(ch, ' ') end --> h e l p
---```
function List.iterate(seq) end

---Concatenation operator.
---@param self pl.List<T>
---@generic U
---@param L U[] -- another List
---@return pl.List<T | U> -- a new list consisting of the list with the elements of the new list appended
---@nodiscard
function List:__concat(L) end

---Equality operator `==`. True iff all elements of two lists are equal.
---@param self pl.List<T>
---@param L pl.List<T> -- another List
---@return boolean
---@nodiscard
function List:__eq(L) end

---How our list should be rendered as a string. Uses `List:join()`.
---@param self pl.List<T>
---@return string
---@nodiscard
function List:__tostring() end

return List
