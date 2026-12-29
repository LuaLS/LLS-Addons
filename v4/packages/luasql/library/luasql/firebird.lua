---@meta

---@class cursor.firebird: luasql.Cursor
local Cursor = {}

---@class conn.firebird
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

---@param statement string
---@param dialect? integer
---@return ...([cursor.firebird]|[number]|[nil,string])
function Connection:execute(statement, dialect) end

---@param value string
---@return string
function Connection:escape(value) end

---@class env.firebird
local Environment = {}

---@param source string
---@param user? string
---@param password? string
---@return ...([conn.firebird]|[nil,string])
function Environment:connect(source, user, password) end

---@return boolean,string?
function Environment:close() end

---@class luasql.firebird: luasql.Driver
local driver = {}

---@return env.firebird
function driver.firebird() end

return driver
