---@meta

table = {}

---@generic T
---@overload fun(list: T[], (readonly) value: T): number
---@param list T[]
---@param pos integer
---@param (readonly) value T
---@writes list[]: T
---@return number
function table.insert(list, pos, value) end

---@overload fun(source: nil): nil
---@param source table
---@param lookup? table
---@return table
function table.Copy(source, lookup) end

---@generic T
---@param target T[]|nil
---@param source T[]
---@return T[]
function table.Add(target, source) end

---@param value table
---@param saveKey? boolean
---@return table
function table.ClearKeys(value, saveKey) end

---@param value table
---@return table
function table.CollapseKeyValue(value) end

---@param source table
---@param target table
function table.CopyFromTo(source, target) end

---@param value table
---@return number
function table.Count(value) end

---@param value table
function table.Empty(value) end

---@param value table
---@param current any
---@return any
function table.FindNext(value, current) end

---@param value table
---@param current any
---@return any
function table.FindPrev(value, current) end

---@param target table|nil
---@param value any
---@return table
function table.ForceInsert(target, value) end

---@param value table
---@param callback fun(key: any, value: any)
function table.ForEach(value, callback) end

---@param value table
---@return any
function table.GetFirstKey(value) end

---@param value table
---@return any
function table.GetFirstValue(value) end

---@param value table
---@return table
function table.GetKeys(value) end

---@param value table
---@return any
function table.GetLastKey(value) end

---@param value table
---@return any
function table.GetLastValue(value) end

---@param value table
---@return any
function table.GetWinningKey(value) end

---@param value table
---@param search any
---@return boolean
function table.HasValue(value, search) end

---@param target table
---@param base table
---@return table
function table.Inherit(target, base) end

---@param value table
---@return boolean
function table.IsEmpty(value) end

---@param value table
---@return boolean
function table.IsSequential(value) end

---@param value table
---@param search any
---@return any
function table.KeyFromValue(value, search) end

---@param value table
---@param search any
---@return table
function table.KeysFromValue(value, search) end

---@param value table
---@return table
function table.LowerKeyNames(value) end

---@param target table
---@param source table
---@param forceOverride? boolean
---@return table
function table.Merge(target, source, forceOverride) end

---@param value table
---@return any,any
function table.Random(value) end

---@generic K, V
---@param value { [K]: V }
---@param search V
---@return K|false
function table.RemoveByValue(value, search) end

---@param value table
---@return table
function table.Reverse(value) end

---@param value table
function table.Shuffle(value) end

---@param value table
---@param descending? boolean
---@return table
function table.SortByKey(value, descending) end

---@param value table
---@param member string
---@param ascending? boolean
function table.SortByMember(value, member, ascending) end

---@param value table
function table.SortDesc(value) end

---@param value table
---@param name? string
---@param nice? boolean
---@return string
function table.ToString(value, name, nice) end

---@param value table
---@param descending? boolean
---@return function
function SortedPairs(value, descending) end

---@param value table
---@param descending? boolean
---@return function,table
function SortedPairsByValue(value, descending) end

---@param value table
---@param member string
---@param descending? boolean
---@return function,table
function SortedPairsByMemberValue(value, member, descending) end

---@param value table
---@param descending? boolean
---@return function,table
function RandomPairs(value, descending) end

---@param ... any
---@return table,number
function table.Pack(...) end

---@param value table
---@param visited? table
---@return table
function table.Sanitise(value, visited) end

---@param value table
---@param visited? table
---@return table
function table.DeSanitise(value, visited) end

---@param value table
---@param key any
---@return table
function table.MemberValuesFromKey(value, key) end

---@param value table
---@return table
function table.Flip(value) end

---@generic T
---@param source T[]
---@param first integer
---@param last integer
---@param targetIndex integer
---@param target? T[]
---@return T[]
function table.move(source, first, last, targetIndex, target) end
