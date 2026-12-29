---@meta

---@class cursor.sqlite3: luasql.Cursor
local Cursor = {}

---@class conn.sqlite3
local Connection = {}

---@return boolean,string?
function Connection:close() end

---@return ...([true]|[nil,string])
function Connection:commit() end

---@return ...([true]|[nil,string])
function Connection:rollback() end

---@param enabled boolean
---@return boolean
function Connection:setautocommit(enabled) end

---@overload fun(self: conn.sqlite3, statement: string, parameters: table): (...([cursor.sqlite3]|[number]|[nil,string]))
---@param statement string
---@param ... luasql.Parameter
---@return ...([cursor.sqlite3]|[number]|[nil,string])
function Connection:execute(statement, ...) end

---@param value string
---@return string?
function Connection:escape(value) end

---@return number
function Connection:getlastautoid() end

---@class env.sqlite3
local Environment = {}

---@param source string
---@param timeout? number
---@param readOnly? boolean
---@return ...([conn.sqlite3]|[nil,string])
function Environment:connect(source, timeout, readOnly) end

---@return boolean,string?
function Environment:close() end

---@class luasql.sqlite3: luasql.Driver
---@field _CLIENTVERSION string
local driver = {}

---@return env.sqlite3
function driver.sqlite3() end

return driver
