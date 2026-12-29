---@meta

table = {}

---@param target table
---@param source table
---@return table
function table.add(target, source) end

---@param target table
---@return string
function table.address(target) end

---@param tbl table
---@param saveKeys? boolean
---@return table
function table.clearKeys(tbl, saveKeys) end

---@param tbl table
---@return table
function table.collapseKeyValue(tbl) end

---@param tbl table
---@param lookup_table? table
---@return table
function table.copy(tbl, lookup_table) end

---@param source table
---@param target table
function table.copyFromTo(source, target) end

---@param tbl table
---@return number
function table.count(tbl) end

---@param tbl table
function table.empty(tbl) end

---@param tbl table
---@param val any
---@return table
function table.forceInsert(tbl, val) end

---@param tbl table
---@return table
function table.getKeys(tbl) end

---@param tbl table
---@return any
function table.getWinningKey(tbl) end

---@param tbl table
---@param val any
---@return boolean
function table.hasValue(tbl, val) end

---@param target table
---@param base table
---@return table
function table.inherit(target, base) end

---@generic T
---@overload fun(list: T[], (readonly) value: T): number
---@param list T[]
---@param pos integer
---@param (readonly) value T
---@writes list[]: T
---@return number
function table.insert(list, pos, value) end

---@param tbl table
---@return boolean
function table.isEmpty(tbl) end

---@param tbl table
---@return boolean
function table.isSequential(tbl) end

---@param tbl table
---@param val any
---@return any
function table.keyFromValue(tbl, val) end

---@param tbl table
---@param val any
---@return table
function table.keysFromValue(tbl, val) end

---@param tbl table
---@return table
function table.lowerKeyNames(tbl) end

---@param dest table
---@param source table
---@return table
function table.merge(dest, source) end

---@param tbl table
---@return any, any
function table.random(tbl) end

---@param tbl table
---@param val any
---@return any
function table.removeByValue(tbl, val) end

---@param tbl table
---@return table
function table.reverse(tbl) end

---@param tbl table
function table.shuffle(tbl) end

---@param tbl table
---@param descending? boolean
function table.sortByKey(tbl, descending) end

---@param tbl table
---@param member any
---@param ascending? boolean
function table.sortByMember(tbl, member, ascending) end

---@param tbl table
---@return table
function table.sortDesc(tbl) end

---@param tbl table
---@param displayName? string
---@param niceFormatting? boolean
---@return string
function table.toString(tbl, displayName, niceFormatting) end
