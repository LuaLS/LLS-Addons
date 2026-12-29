---@meta

---@class cursor.postgres: luasql.Cursor
local Cursor = {}

---@return number
function Cursor:numrows() end

---@class conn.postgres
local Connection = {}

---@return boolean,string?
function Connection:close() end

---@return boolean
function Connection:commit() end

---@return boolean
function Connection:rollback() end

---@param enabled boolean
---@return boolean
function Connection:setautocommit(enabled) end

---@param statement string
---@return ...([cursor.postgres]|[number]|[nil,string])
function Connection:execute(statement) end

---@param value string
---@return ...([string]|[nil,string])
function Connection:escape(value) end

---@class env.postgres
local Environment = {}

---@param source string
---@param user? string
---@param password? string
---@param host? string
---@param port? string|integer
---@return ...([conn.postgres]|[nil,string])
function Environment:connect(source, user, password, host, port) end

---@return boolean,string?
function Environment:close() end

---@class luasql.postgres: luasql.Driver
---@field _CLIENTVERSION string
local driver = {}

---@return env.postgres
function driver.postgres() end

return driver
