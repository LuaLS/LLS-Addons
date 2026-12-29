---@meta

---@class AsyncJob
local Job = {}

function Job:cancel() end


---@class ModChannel
local Channel = {}

function Channel:leave() end

---@return boolean?
function Channel:is_writeable() end

---@param message string
function Channel:send_all(message) end


---@class core.HTTPRequest
---@field url string
---@field timeout? number
---@field method? 'GET'|'POST'|'PUT'|'DELETE'|'HEAD'
---@field data? string|table<string,string>
---@field user_agent? string
---@field extra_headers? string[]
---@field multipart? boolean
---@field post_data? string|table<string,string>

---@class core.HTTPResult
---@field completed boolean
---@field succeeded boolean
---@field timeout boolean
---@field code number
---@field data string

---@class core.HTTPApi
---@field fetch fun(request:core.HTTPRequest,callback:fun(result:core.HTTPResult))
---@field fetch_async fun(request:core.HTTPRequest):string
---@field fetch_async_get fun(handle:string):core.HTTPResult

---@class core.MediaOptions
---@field filepath? string
---@field filedata? string
---@field filename? string
---@field to_player? string
---@field ephemeral? boolean

---@generic ...P
---@param time number
---@param callback fun(...P)
---@param ...P any
---@return AsyncJob
function core.after(time, callback, ...) end

---@generic ...P, R,S
---@param task fun(...P):(R,S)
---@param callback fun(value:R,other?:S,...:any)
---@param ...P any
---@return AsyncJob
function core.handle_async(task, callback, ...) end

---@param path string
---@return boolean
function core.register_async_dofile(path) end

---@param name string
---@return ModChannel?
function core.mod_channel_join(name) end

---@param options core.MediaOptions|string
---@param callback? fun(name:string)
---@return boolean
function core.dynamic_add_media(options, callback) end

---@return core.HTTPApi?
function core.request_http_api() end

---@param key string
---@return any
function core.ipc_get(key) end

---@param key string
---@param value any
function core.ipc_set(key, value) end

---@param key string
---@param old any
---@param new any
---@return boolean
function core.ipc_cas(key, old, new) end

---@param key string
---@param timeout number
---@return boolean
function core.ipc_poll(key, timeout) end
