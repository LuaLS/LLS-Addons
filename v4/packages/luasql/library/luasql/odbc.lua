---@meta

---@class cursor.odbc: luasql.Cursor
local Cursor = {}

---@class stmt.odbc
local Statement = {}

---@return string[]?
function Statement:getparamtypes() end

---@overload fun(self: stmt.odbc, parameters: table): (...([cursor.odbc]|[number]|[nil,string]))
---@param ... luasql.Parameter
---@return ...([cursor.odbc]|[number]|[nil,string])
function Statement:execute(...) end

---@return boolean,string?
function Statement:close() end

---@class conn.odbc
local Connection = {}

---@return boolean,string?
function Connection:close() end

---@return ...([true]|[nil,string])
function Connection:commit() end

---@return ...([true]|[nil,string])
function Connection:rollback() end

---@param enabled boolean
---@return ...([true]|[nil,string])
function Connection:setautocommit(enabled) end

---@overload fun(self: conn.odbc, statement: string, parameters: table): (...([cursor.odbc]|[number]|[nil,string]))
---@param statement string
---@param ... luasql.Parameter
---@return ...([cursor.odbc]|[number]|[nil,string])
function Connection:execute(statement, ...) end

---@param statement string
---@return ...([stmt.odbc]|[nil,string])
function Connection:prepare(statement) end

---@class env.odbc
local Environment = {}

---@param source string
---@param user? string
---@param password? string
---@return ...([conn.odbc]|[nil,string])
function Environment:connect(source, user, password) end

---@return boolean,string?
function Environment:close() end

---@class luasql.odbc: luasql.Driver
local driver = {}

---@return ...([env.odbc]|[nil,string])
function driver.odbc() end

return driver
