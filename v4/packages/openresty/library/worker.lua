---@meta _

---@class ngx.config
---@field subsystem 'http'
---@field debug boolean
---@field nginx_version integer
---@field ngx_lua_version integer
local config = {}

---@return string
function config.prefix() end

---@return string
function config.nginx_configure() end

---@class ngx.worker
local worker = {}

---@return boolean
function worker.exiting() end

---@return integer
function worker.pid() end

---@return ...ngx.result<integer[]>
function worker.pids() end

---@return integer
function worker.count() end

---@return integer?
function worker.id() end

---@class ngx.thread
local threads = {}

---Start a child coroutine in the current request.
---@param callback function
---@param ... any
---@return thread
function threads.spawn(callback, ...) end

---Collect the first child to finish.
---@param child thread
---@param ... thread
---@return boolean, ...: any
function threads.wait(child, ...) end

---@param child thread
---@return ...ngx.result<1>
function threads.kill(child) end

---@param threadpool string
---@param module_name string
---@param func_name string
---@param ... any
---@return boolean, ...: any
function ngx.run_worker_thread(threadpool, module_name, func_name, ...) end

---@alias ngx.timer.callback fun(premature: boolean, ...: any)

---@class ngx.timer
local timer = {}

---Schedule a single callback after a delay in seconds.
---@param delay number
---@param callback ngx.timer.callback
---@param ... any
---@return ...ngx.result<1>
function timer.at(delay, callback, ...) end

---Run a callback repeatedly with a positive interval in seconds.
---@param delay number
---@param callback ngx.timer.callback
---@param ... any
---@return ...ngx.result<1>
function timer.every(delay, callback, ...) end

---@return integer
function timer.running_count() end

---@return integer
function timer.pending_count() end
