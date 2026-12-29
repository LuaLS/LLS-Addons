---@meta skynet.socketdriver

---@import 'skynet.socket' { Payload, SocketInfo }

---@overload fun(buffer: userdata, pool: nil, sep: string): true?
---@param buffer userdata
---@param pool table
---@param sep string
---@return string?
local function readline(buffer, pool, sep) end

---@class(local) Driver
---@field shutdown fun(id: integer)
---@field close fun(id: integer)
---@field pause fun(id: integer)
---@field header fun(data: string): integer
---@field udp_address fun(address: string): (string, integer)
---@field resolve fun(host: string): string[]
---@field udp_dial fun(addr: string, port?: integer): integer
---@field udp_listen fun(addr: string, port?: integer): integer
---@field udp_connect fun(id: integer, addr: string, port?: integer)
---@field connect fun(addr: string, port?: integer): integer
---@field listen fun(host: string, port: integer, backlog?: integer): integer
---@field bind fun(os_fd: integer): integer
---@field start fun(id: integer)
---@field nodelay fun(id: integer)
---@field send fun(id: integer, data: Payload, size?: integer): boolean
---@field lsend fun(id: integer, data: Payload, size?: integer): boolean
---@field udp fun(host?: string, port?: integer): integer
---@field udp_send fun(id: integer, address: string, data: Payload, size?: integer): boolean
---@field info fun(): SocketInfo[]
---@field buffer fun(): userdata
---@field push fun(buffer: userdata, pool: table, data: userdata, size: integer): integer
---@field pop fun(buffer: userdata, pool: table, size: integer): (string?, integer)
---@field drop fun(data: userdata, size: integer)
---@field readall fun(buffer: userdata, pool: table): string
---@field clear fun(buffer: userdata, pool: table)
---@field readline $readline
---@field str2p fun(data: string): (userdata, integer)
---@field unpack fun(msg: userdata, size: integer): (integer, integer, integer, string|userdata, string?)
local socketdriver = {}

return socketdriver
