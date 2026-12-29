---@meta

---@param p? number
---@param y? number
---@param r? number
---@return Angle
function Angle(p, y, r) end

---@param r? number|string
---@param g? number
---@param b? number
---@param a? number
---@return Color
function Color(r, g, b, a) end

---@param t? table|Angle
---@param v? Vector
---@return VMatrix
function Matrix(t, v) end

---@param r? number
---@param i? number
---@param j? number
---@param k? number
---@return Quaternion
function Quaternion(r, i, j, k) end

---@param x? number
---@param y? number
---@param z? number
---@return Vector
function Vector(x, y, z) end

---@param x? number
---@param y? number
---@return Vector2
function Vector2(x, y) end

---@param domain string
---@param port? number
---@param secure? boolean
---@param path? string
---@return WebSocket
function WebSocket(domain, port, secure, path) end

---@overload fun<T: truly, ...R>((readonly) expression: T, (readonly) ...R): (T, ...R)
---@overload fun(expression: falsy, (readonly) msg?: any, (readonly) ...): never
---@narrow expression
function assert(expression, msg, ...) end

---@return Entity
function chip() end

---@param name string
---@param super? table
---@return table
function class(name, super) end

---@param cmd string
function concmd(cmd) end

---@return number
function concmdLeft() end

---@return number
function concmdRate() end

---@return number
function cpuAverage() end

---@return number
function cpuMax() end

---@return number
function cpuTotalAverage() end

---@return number
function cpuTotalUsed() end

---@return number
function cpuUsed() end

---@param stringToHash string
---@return string
function crc(stringToHash) end

---@param path string
---@param loadpriority? table
---@return table
function dodir(path, loadpriority) end

---@param path string
---@param ... any
---@return any ...
function dofile(path, ...) end

---@param ply Player
---@param active boolean
function enableHud(ply, active) end

---@param num number
---@return Entity
function entity(num) end

---@param msg any
---@param level? integer
---@return never
function error(msg, level) end

---@return Angle
function eyeAngles() end

---@return Vector
function eyePos() end

---@return Vector
function eyeVector() end

---@return table
function getLibraries() end

---@param sfType string
---@return table
function getMethods(sfType) end

---@param path string
---@return string?, function?
function getScript(path) end

---@param ent? Entity
---@return table, table?
function getScripts(ent) end

---@return string
function getUserdata() end

---@param location? function|number
---@return table?
function getfenv(location) end

---@param (readonly) tbl any
---@return table?
function getmetatable(tbl) end

---@param perm string
---@param obj any
---@return boolean, string
function hasPermission(perm, obj) end

---@generic T:table
---@param (readonly) tbl T
---@return fun<V>((readonly) values: V[], index?: integer): (integer, V - nil)
---@return T
---@return integer
function ipairs(tbl) end

---@return boolean
function isFirstTimePredicted() end

---@param object any
---@return boolean
function isValid(object) end

---@param x any
---@return boolean
function isbool(x) end

---@param x any
---@return boolean
function isfunction(x) end

---@param x any
---@return boolean
function isnumber(x) end

---@param x any
---@return boolean
function isstring(x) end

---@param x any
---@return boolean
function istable(x) end

---@param code string
---@param identifier? string
---@param env? table
---@return ...([function]|[nil,string])
function load(code, identifier, env) end

---@param code string
---@param identifier? string
---@param env? table
---@return ...([function]|[nil,string])
function loadstring(code, identifier, env) end

---@param localPos Vector
---@param localAng Angle
---@param originPos Vector
---@param originAngle Angle
---@return Vector, Angle
function localToWorld(localPos, localAng, originPos, originAngle) end

---@generic K, V
---@param (readonly) tbl table<K,V>
---@param key? K
---@return ...([K,V - nil]|[nil])
function next(tbl, key) end

---@return Player
function owner() end

---@generic T:table
---@param (readonly) tbl T
---@return fun<K,V>((readonly) values:table<K,V>, (readonly) key?:K): (K,V - nil)
---@return T
---@return nil
function pairs(tbl) end

---@overload async[func] fun<...A, ...R>(func: async fun(...A): (...R), ...A): (true,...R)
---@overload async[func] fun<...A>(func: async fun(...A), ...A): (false,any)
---@async func
---@param func async fun(...):...
---@param ... any
---@return boolean
---@return ... any
function pcall(func, ...) end

---@return boolean
function permissionRequestSatisfied() end

---@param num? number
---@return Player
function player(num) end

---@param ... any
function print(...) end

---@param ... any
function printConsole(...) end

---@param ply Player
---@param ... any
function printHud(ply, ...) end

---@param mtype number
---@param text string
function printMessage(mtype, text) end

---@return number
function printRate() end

---@return number
function printSizeLeft() end

---@param tbl table
function printTable(tbl) end

---@return number
function ramAverage() end

---@return number
function ramMax() end

---@return number
function ramUsed() end

---@generic T:table, K
---@param (readonly) tbl T
---@param (readonly) key K
---@reads tbl[K]
---@return Lua.RawMember<T,K>
function rawget(tbl, key) end

---@generic K, V
---@param tbl table
---@param key K
---@param value V
---@writes tbl[K]: V
function rawset(tbl, key, value) end

---@param path string
---@param ... any
---@return any
function require(path, ...) end

---@param path string
---@param loadpriority? table
---@return table
function requiredir(path, loadpriority) end

---@param chip? Entity
function restart(chip) end

---@generic I:integer, ...T
---@overload fun(index:'#', (readonly) ...): integer
---@param index I
---@param (readonly) ...T any
---@return ...Lua.Select<I,T>
function select(index, ...) end

function sendPermissionRequest() end

---@param author string
function setAuthor(author) end

---@param txt string
function setClipboardText(txt) end

---@param name string
function setName(name) end

---@param quota number
function setSoftQuota(quota) end

---@param str string
function setUserdata(str) end

---@param location function|number
---@param environment table
---@return function?
function setfenv(location, environment) end

---@generic T:table, M:table|nil
---@overload fun<K,V>(tbl:T, (readonly) meta:{__index:fun(obj:T,key:K):V}): Lua.WithFallback<T,{[K]:V}>
---@param tbl T
---@param (readonly) meta M
---@return Lua.WithFallback<T,M['__index']>
function setmetatable(tbl, meta) end

---@param perms table
---@param desc string
---@param showOnUse boolean
function setupPermissionRequest(perms, desc, showOnUse) end

---@param enable boolean
function shareScripts(enable) end

---@param tbl table
---@param predicate? function
---@return function
function sortedPairs(tbl, predicate) end

---@return boolean
function superuser() end

---@param msg string
---@param level? number
---@param uncatchable? boolean
---@return never
function throw(msg, level, uncatchable) end

---@generic T
---@overload fun<S:string,B:integer>(value:S, base:B): Lua.NumberFromText<S,B>
---@param (readonly) value T
---@return Lua.NumberFromText<T>
function tonumber(value) end

---@param obj any
---@return string
function tostring(obj) end

---@param func function
---@param catch? fun(err:any)
function try(func, catch) end

---@param obj any
---@return string
function type(obj) end

---@generic T:any[], I:integer = 1, J:integer = nil
---@param (readonly) tbl T
---@param startIndex? I
---@param endIndex? J
---@return ...Lua.Unpack<T,I,J>
function unpack(tbl, startIndex, endIndex) end

---@return string
function version() end

---@param pos Vector
---@param ang Angle
---@param newSystemOrigin Vector
---@param newSystemAngles Angle
---@return Vector, Angle
function worldToLocal(pos, ang, newSystemOrigin, newSystemAngles) end

---@overload async[func] fun<...P, ...R>(func: async fun(...P): (...R), callback: function, ...P): (true, ...R)
---@overload async[func] fun<...P, ...H>(func: async fun(...P), callback: fun(err:any, trace:string): (...H), ...P): (false, ...H)
---@async func
---@param func async fun(...):...
---@param callback function
---@param arg1? any
---@param ... any
---@return boolean
---@return any
---@return ... any
function xpcall(func, callback, arg1, ...) end
