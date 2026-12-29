---@meta

---@class cursor.mysql: luasql.Cursor
local Cursor = {}

---@return number
function Cursor:numrows() end

---@param row integer
function Cursor:seek(row) end

---@return boolean
function Cursor:hasnextresult() end

---@return ...([true]|[false,integer,string?])
function Cursor:nextresult() end

---@class conn.mysql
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
---@return ...([cursor.mysql]|[number]|[nil,string])
function Connection:execute(statement) end

---@param value string
---@return string
function Connection:escape(value) end

---@return integer
function Connection:getlastautoid() end

---@return boolean
function Connection:ping() end

---@class env.mysql
local Environment = {}

---@param source string
---@param user? string
---@param password? string
---@param host? string
---@param port? integer
---@param socket? string
---@param flags? integer
---@return ...([conn.mysql]|[nil,string])
function Environment:connect(source, user, password, host, port, socket, flags) end

---@return boolean,string?
function Environment:close() end

---@class luasql.mysql: luasql.Driver
---@field _CLIENTVERSION string
local driver = {}

---@return env.mysql
function driver.mysql() end

return driver
