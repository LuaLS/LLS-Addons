---@meta http.websocket

---@import 'http.httpc' { Headers }

---@class(local) Handler
---@field connect? fun(id: integer)
---@field handshake? fun(id: integer, header: Headers, url: string)
---@field message? fun(id: integer, data: string, opcode: string)
---@field ping? fun(id: integer)
---@field pong? fun(id: integer)
---@field close? fun(id: integer, code?: integer, reason?: string)
---@field error? fun(id: integer, err: any)
---@field warning? fun(socket: { id: integer }, size: integer)

---@class(local) WebSocket
---@field accept fun(socket_id: integer, handle: Handler, protocol?: 'ws'|'wss', addr?: string, options?: { upgrade?: table }): (boolean, string?)
---@field connect fun(url: string, header?: Headers, timeout?: integer): integer
---@field read fun(id: integer): (string|false, string?)
---@field write fun(id: integer, data: string, fmt?: 'text'|'binary', masking_key?: integer)
---@field ping fun(id: integer)
---@field addrinfo fun(id: integer): string?
---@field real_ip fun(id: integer): string?
---@field close fun(id: integer, code?: integer, reason?: string)
---@field is_close fun(id: integer): boolean
local websocket = {}

return websocket
