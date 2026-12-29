---@meta

---@alias luvit.net.Address { ip: string, port: integer, family: string }

---@alias luvit.net.Options { port: integer, host?: string, handle?: userdata }

---@alias luvit.net.Listener fun(socket: luvit.net.Socket)

---@class luvit.net.Socket: luvit.stream.Duplex
local Socket = {}

---@param options? table
---@return luvit.net.Socket
function Socket:new(options) end

---@param ip string
---@param port integer
function Socket:bind(ip, port) end

---@return luvit.net.Address?
---@return string?
function Socket:address() end

---@return luvit.net.Address?
---@return string?
function Socket:getsockname() end

---@param milliseconds integer
---@param callback? function
function Socket:setTimeout(milliseconds, callback) end

---@param callback? function
function Socket:shutdown(callback) end

---@param enable boolean
function Socket:nodelay(enable) end

---@param enable boolean
---@param delay? integer
function Socket:keepalive(enable, delay) end

---@return integer
function Socket:getSendBufferSize() end

---@return integer
function Socket:getRecvBufferSize() end

---@param size integer
---@return integer
function Socket:setSendBufferSize(size) end

---@param size integer
---@return integer
function Socket:setRecvBufferSize(size) end

---@overload fun(options: luvit.net.Options, callback?: function): luvit.net.Socket
---@overload fun(port: integer, callback: function): luvit.net.Socket
---@param port integer
---@param host? string
---@param callback? function
---@return luvit.net.Socket
function Socket:connect(port, host, callback) end

---@param error? any
---@param callback? function
function Socket:destroy(error, callback) end

function Socket:pause() end

function Socket:resume() end

---@param queueSize? integer
function Socket:listen(queueSize) end

---@class luvit.net.Server: luvit.core.Emitter
local Server = {}

---@return luvit.net.Server
function Server:new() end

---@overload fun(listener: luvit.net.Listener)
---@param options table
---@param listener luvit.net.Listener
function Server:init(options, listener) end

---@overload fun(port: integer, callback: function): luvit.net.Server
---@param port integer
---@param host? string
---@param callback? function
---@return self
function Server:listen(port, host, callback) end

---@return luvit.net.Address?
function Server:address() end

---@param callback? function
function Server:close(callback) end

---@param error? any
---@param callback? function
function Server:destroy(error, callback) end

local net = { Server = Server, Socket = Socket }

---@overload fun(options: luvit.net.Options, callback?: function): luvit.net.Socket
---@overload fun(port: integer, callback: function): luvit.net.Socket
---@param port integer
---@param host? string
---@param callback? function
---@return luvit.net.Socket
function net.createConnection(port, host, callback) end

---@overload fun(options: luvit.net.Options, callback?: function): luvit.net.Socket
---@overload fun(port: integer, callback: function): luvit.net.Socket
---@param port integer
---@param host? string
---@param callback? function
---@return luvit.net.Socket
function net.connect(port, host, callback) end

---@overload fun(listener: luvit.net.Listener): luvit.net.Server
---@param options table
---@param listener luvit.net.Listener
---@return luvit.net.Server
function net.createServer(options, listener) end

return net
