---@meta

---@class WebSocket
local Methods = {}

function Methods:close() end

function Methods:connect() end

---@return number
function Methods:getState() end

---@param msg string
function Methods:write(msg) end
