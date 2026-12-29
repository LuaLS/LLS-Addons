---@meta http.sockethelper

---@class(local) SocketError
---@overload fun(info: any): SocketError

---@class(local) SocketHelper
---@field socket_error SocketError
---@field readfunc fun(fd: integer, pre?: string): fun(size?: integer): string
---@field writefunc fun(fd: integer): fun(content: string)
---@field readall fun(fd: integer): string|false
---@field connect fun(host: string, port: integer, timeout?: integer): integer
---@field close fun(fd: integer)
---@field shutdown fun(fd: integer)
local sockethelper = {}

return sockethelper
