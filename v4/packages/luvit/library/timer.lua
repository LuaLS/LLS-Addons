---@meta

---@class luvit.timer.Handle
local Timer = {}

---@param timeout integer
---@param interval integer
---@param callback function
function Timer:start(timeout, interval, callback) end

function Timer:stop() end

function Timer:again() end

function Timer:close() end

function Timer:ref() end

function Timer:unref() end

---@return boolean
function Timer:is_active() end

---@return boolean
function Timer:is_closing() end

---@return boolean
function Timer:has_ref() end

---@param interval integer
function Timer:set_repeat(interval) end

---@return integer
function Timer:get_repeat() end

local timer = {}

---@param delay integer
---@param coroutine? thread
function timer.sleep(delay, coroutine) end

---@param delay integer
---@param callback function
---@param ... any
---@return luvit.timer.Handle
function timer.setTimeout(delay, callback, ...) end

---@param delay integer
---@param callback function
---@param ... any
---@return luvit.timer.Handle
function timer.setInterval(delay, callback, ...) end

---@param handle luvit.timer.Handle
function timer.clearTimeout(handle) end

---@param handle luvit.timer.Handle
function timer.clearInterval(handle) end

---@param handle luvit.timer.Handle
function timer.clearTimer(handle) end

---@param callback function
---@param ... any
function timer.setImmediate(callback, ...) end

---@param item table
---@param delay integer
function timer.enroll(item, delay) end

---@param item table
function timer.unenroll(item) end

---@param item table
function timer.active(item) end

return timer
