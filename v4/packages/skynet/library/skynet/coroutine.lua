---@meta skynet.coroutine

---@class(local) Coroutines
---@field isyieldable fun(co?: thread): boolean
---@field running fun(): (thread, boolean)
---@field create fun(f: function): thread
---@field resume fun(co: thread, ...: any): (boolean, ...any)
---@field thread fun(co: thread): (thread?, boolean)
---@field status fun(co: thread): 'running'|'suspended'|'normal'|'dead'|'blocked'
---@field yield fun(...: any): (...any)
---@field wrap fun(f: function): fun(...: any): (...any)
---@field close fun(co: thread): (boolean, any?)
local coroutine = {}

return coroutine
