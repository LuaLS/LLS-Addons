---@meta

---@class luvit.process.Environment
---@field [string] string
local Environment = {}

---@param key string
---@return string?
function Environment.get(key) end

---@return function
---@return string[]
---@return nil
function Environment.iterate() end

---@alias luvit.process.Cpu { user: number, system: number }

---@class luvit.process.Process: luvit.core.Emitter
---@field argv string[]
---@field pid integer
---@field exitCode integer
---@field env luvit.process.Environment
---@field stdin luvit.stream.Readable
---@field stdout luvit.stream.Writable
---@field stderr luvit.stream.Writable
local Process = {}

---@param code? integer
function Process:exit(code) end

---@return {rss:integer,heapUsed:number}
function Process:memoryUsage() end

---@param previous? luvit.process.Cpu
---@return luvit.process.Cpu?
---@return string?
function Process:cpuUsage(previous) end

---@param event string
---@param listener function
function Process:on(event, listener) end

---@return string
function Process.cwd() end

---@param pid integer
---@param signal? string|integer
function Process.kill(pid, signal) end

---@param callback function
---@param ... any
function Process.nextTick(callback, ...) end

local module = {}

---@return luvit.process.Process
function module.globalProcess() end

return module
