---@meta

---@class luvit.utils: luvit.prettyPrint
local utils = {}

---@param fn function
---@param receiver any
---@param ... any
---@return function
function utils.bind(fn, receiver, ...) end

---@param err? any
function utils.noop(err) end

---@param continuation function|thread|nil
---@param fn function
---@param ... any
---@return any ...
function utils.adapt(continuation, fn, ...) end

---@param coroutine thread
---@param ... any
function utils.assertResume(coroutine, ...) end

return utils
