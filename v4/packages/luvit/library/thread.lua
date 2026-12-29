---@meta

---@class luvit.thread.Worker: luvit.core.Object
local Worker = {}

---@param ... any
function Worker:queue(...) end

local thread = {}

---@param fn function|string
---@param ... any
---@return userdata
function thread.start(fn, ...) end

---@param handle userdata
---@return boolean
function thread.join(handle) end

---@param left userdata
---@param right userdata
---@return boolean
function thread.equals(left, right) end

---@return userdata
function thread.self() end

---@param fn function|string
---@param notify function
---@return luvit.thread.Worker
function thread.work(fn, notify) end

---@param worker luvit.thread.Worker
---@param ... any
function thread.queue(worker, ...) end

return thread
