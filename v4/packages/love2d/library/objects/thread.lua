---@meta

---@class love.Channel: love.Object
local Channel = {}

function Channel:clear() end

---@param timeout? number
---@return any
function Channel:demand(timeout) end

---@return number
function Channel:getCount() end

---@param id number
---@return boolean
function Channel:hasRead(id) end

---@return any
function Channel:peek() end

---@param callback function
---@param ... any
---@return ...any
function Channel:performAtomic(callback, ...) end

---@return any
function Channel:pop() end

---@param value any
---@return number
function Channel:push(value) end

---@param value any
---@param timeout? number
---@return boolean
function Channel:supply(value, timeout) end

---@class love.Thread: love.Threadable
local Thread = {}

---@return string?
function Thread:getError() end

---@return boolean
function Thread:isRunning() end

---@param ... any
---@return boolean
function Thread:start(...) end

function Thread:wait() end

---@class love.Threadable: love.Object
local Threadable = {}
