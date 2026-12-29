---@meta socket.tp

---@alias Socket.Create fun(): (TCPSocketMaster?, string?)
---@alias Socket.ReplyCheck string|string[]|fun(code: integer, reply: string): (integer?, string)

---@class Socket.TPConnection
---@field c TCPSocketClient
local connection = {}

---@return string? address
---@return integer|string portOrError
---@return SocketFamily? family
function connection:getpeername() end

---@return string? address
---@return integer|string portOrError
---@return SocketFamily? family
function connection:getsockname() end

---@param expected Socket.ReplyCheck
---@return integer? code
---@return string reply
function connection:check(expected) end

---@param cmd string
---@param arg? string
---@return integer? last
---@return string? err
---@return integer? partial
function connection:command(cmd, arg) end

---@param sink ltn12.Sink
---@param pattern? ReceivePatternMode|integer
---@return integer|boolean|Lua.File|nil
---@return string? err
function connection:sink(sink, pattern) end

---@param data string
---@return integer? last
---@return string? err
---@return integer? partial
function connection:send(data) end

---@param pattern? ReceivePatternMode|integer
---@return string? data
---@return string? err
---@return string? partial
function connection:receive(pattern) end

---@return integer
function connection:getfd() end

---@return boolean
function connection:dirty() end

---@return TCPSocketClient
function connection:getcontrol() end

---@param source ltn12.Source
---@param step? ltn12.Step
---@return 1? success
---@return string? err
function connection:source(source, step) end

---@return 1
function connection:close() end

---@class Socket.TP
---@field TIMEOUT number
---@field MAXLINE integer
---@field MAXREPLY integer
local tp = {}

---@param host string
---@param port integer|string
---@param timeout? number
---@param create? Socket.Create
---@return Socket.TPConnection? connection
---@return string? err
function tp.connect(host, port, timeout, create) end

return tp
