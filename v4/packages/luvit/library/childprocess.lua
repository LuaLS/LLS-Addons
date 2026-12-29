---@meta

---@class luvit.childprocess.Process: luvit.core.Emitter
---@field pid integer|string
---@field handle userdata?
---@field stdin luvit.stream.Writable?
---@field stdout luvit.stream.Readable?
---@field stderr luvit.stream.Readable?
local Child = {}

---@param handle userdata
function Child:setHandle(handle) end

---@param pid integer
function Child:setPid(pid) end

---@param signal? string|integer
function Child:kill(signal) end

---@param err? any
function Child:close(err) end

---@param err? any
function Child:destroy(err) end

---@alias luvit.childprocess.Callback fun(err: any, stdout: string, stderr: string)

local childprocess = {}

---@param command string
---@param args? string[]
---@param options? table
---@return luvit.childprocess.Process
function childprocess.spawn(command, args, options) end

---@overload fun(command: string, callback: luvit.childprocess.Callback): luvit.childprocess.Process
---@param command string
---@param options? table
---@param callback? luvit.childprocess.Callback
---@return luvit.childprocess.Process
function childprocess.exec(command, options, callback) end

---@overload fun(file: string, callback: luvit.childprocess.Callback): luvit.childprocess.Process
---@overload fun(file: string, args: string[], callback: luvit.childprocess.Callback): luvit.childprocess.Process
---@param file string
---@param args? string[]
---@param options? table
---@param callback? luvit.childprocess.Callback
---@return luvit.childprocess.Process
function childprocess.execFile(file, args, options, callback) end

return childprocess
