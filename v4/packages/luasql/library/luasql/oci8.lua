---@meta

---@class cursor.oci8: luasql.Cursor
local Cursor = {}

---@return number
function Cursor:numrows() end

---@class conn.oci8
local Connection = {}

---@return boolean,string?
function Connection:close() end

function Connection:commit() end

function Connection:rollback() end

---@param enabled boolean
---@return boolean
function Connection:setautocommit(enabled) end

---@param statement string
---@return ...([cursor.oci8]|[number]|[nil,string])
function Connection:execute(statement) end

---@class env.oci8
local Environment = {}

---@param source string
---@param user? string
---@param password? string
---@return ...([conn.oci8]|[nil,string])
function Environment:connect(source, user, password) end

---@return boolean,string?
function Environment:close() end

---@class luasql.oci8: luasql.Driver
local driver = {}

---@return env.oci8
function driver.oci8() end

return driver
