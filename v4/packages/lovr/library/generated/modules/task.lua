---@meta

lovr.task = {}

---@param task thread
---@return string|nil
function lovr.task.getStatus(task) end

---@return function
function lovr.task.poll() end

---@param ... any
---@return boolean, ... any
function lovr.task.resume(...) end

---@param f function
---@param ... any
---@return thread
function lovr.task.start(f, ...) end

---@overload fun(t: thread[]): (... any)
---@param ... thread
---@return ... any
function lovr.task.wait(...) end
