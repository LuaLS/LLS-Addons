---@meta ngx.semaphore

---@class ngx.semaphore
local sem = {}

---@param initial? integer
---@return ...ngx.result<ngx.semaphore>
function sem.new(initial) end

---Acquire one unit or return nil and an error on timeout.
---@param seconds number
---@return ...ngx.result<true>
function sem:wait(seconds) end

---@param count? integer
---@return true
function sem:post(count) end

---@return integer
function sem:count() end

return sem
