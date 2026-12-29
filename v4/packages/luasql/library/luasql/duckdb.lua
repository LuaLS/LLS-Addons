---@meta

---@class cursor.duckdb: luasql.Cursor
local Cursor = {}

---@return number
function Cursor:numrows() end

---@class conn.duckdb
local Connection = {}

---@return boolean,string?
function Connection:close() end

---@return boolean
function Connection:commit() end

---@return ...([true]|[nil,string])
function Connection:rollback() end

---@param enabled boolean
---@return boolean
function Connection:setautocommit(enabled) end

---@param statement string
---@return ...([cursor.duckdb]|[number]|[nil,string])
function Connection:execute(statement) end

---@class env.duckdb
local Environment = {}

---@param source string
---@return ...([conn.duckdb]|[nil,string])
function Environment:connect(source) end

---@return boolean,string?
function Environment:close() end

---@class luasql.duckdb: luasql.Driver
local driver = {}

---@return env.duckdb
function driver.duckdb() end

return driver
