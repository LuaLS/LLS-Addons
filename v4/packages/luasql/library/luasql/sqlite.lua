---@meta

---@class cursor.sqlite: luasql.Cursor
local Cursor = {}

---@class conn.sqlite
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
---@return ...([cursor.sqlite]|[number]|[nil,string])
function Connection:execute(statement) end

---@param value string
---@return string?
function Connection:escape(value) end

---@class env.sqlite
local Environment = {}

---@param source string
---@return ...([conn.sqlite]|[nil,string])
function Environment:connect(source) end

---@return boolean,string?
function Environment:close() end

---@class luasql.sqlite: luasql.Driver
---@field _CLIENTVERSION string
local driver = {}

---@return env.sqlite
function driver.sqlite() end

return driver
