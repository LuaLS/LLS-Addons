---@meta skynet.socket

---@alias(local) Payload string|string[]|userdata
---@alias(local) Datagram fun(data: string, address: string)

---@class(local) SocketInfo
---@field id integer
---@field address integer
---@field type 'TCP'|'UDP'|'LISTEN'|'BIND'|'CLOSING'|'UNKNOWN'
---@field accept? integer
---@field sock? string
---@field peer? string
---@field read? integer
---@field write? integer
---@field wbuffer? integer
---@field rtime? integer
---@field wtime? integer
---@field reading? boolean
---@field writing? boolean

---@class(local) Socket
---@field open fun(addr: string, port?: integer): (integer?, string?)
---@field bind fun(os_fd: integer): (integer?, string?)
---@field stdin fun(): (integer?, string?)
---@field start fun(id: integer, func?: fun(newid: integer, addr: string)): (integer?, string?)
---@field listen fun(host: string, port?: integer, backlog?: integer): (integer, string, integer)
---@field close_fd fun(id: integer)
---@field read fun(id: integer, sz?: integer): (string|false, string?)
---@field readline fun(id: integer, sep?: string): (string|false, string?)
---@field readall fun(id: integer): string|false
---@field block fun(id: integer): boolean
---@field write fun(id: integer, data: Payload, size?: integer): boolean
---@field lwrite fun(id: integer, data: Payload, size?: integer): boolean
---@field invalid fun(id: integer): boolean
---@field disconnected fun(id: integer): boolean?
---@field abandon fun(id: integer)
---@field limit fun(id: integer, limit: integer)
---@field udp fun(callback?: Datagram, host?: string, port?: integer): integer
---@field shutdown fun(id: integer)
---@field close fun(id: integer)
---@field pause fun(id: integer)
---@field header fun(data: string): integer
---@field udp_address fun(address: string): (string, integer)
---@field resolve fun(host: string): string[]
---@field udp_dial fun(addr: string, port?: integer, callback?: Datagram): integer
---@field udp_listen fun(addr: string, port?: integer, callback?: Datagram): integer
---@field udp_connect fun(id: integer, addr: string, port?: integer, callback?: Datagram)
---@field sendto fun(id: integer, address: string, data: Payload, size?: integer): boolean
---@field netstat fun(): SocketInfo[]
---@field warning fun(id: integer, callback?: fun(id: integer, size: integer))
---@field onclose fun(id: integer, callback?: fun(id: integer))
local socket = {}

return socket
