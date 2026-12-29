---@meta

---@class Thread: Object
local Methods = {}

---@return string|nil
function Methods:getError() end

---@return boolean
function Methods:isRunning() end

---@param ... any
function Methods:start(...) end

function Methods:wait() end
