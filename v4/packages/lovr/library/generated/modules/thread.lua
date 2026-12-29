---@meta

lovr.thread = {}

---@param f function
---@param ... any
---@return ... any
function lovr.thread.call(f, ...) end

---@param name string
---@return Channel
function lovr.thread.getChannel(name) end

---@return number
function lovr.thread.getWorkerCount() end

---@return Channel
function lovr.thread.newChannel() end

---@overload fun(file: string|Blob): Thread
---@param code string
---@return Thread
function lovr.thread.newThread(code) end
