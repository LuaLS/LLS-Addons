---@meta skynet.socketchannel

---@import 'skynet.socket' { Payload }

---@class(local) Reader
---@field [1] integer
---@field read fun(self: Reader, size?: integer): string
---@field readline fun(self: Reader, sep?: string): string

---@alias(local) Backup string|{ host: string, port: integer }
---@alias(local) Response fun(sock: Reader): (boolean, any, boolean?)
---@alias(local) Session string|integer

---@class(local) Options
---@field host string
---@field port integer
---@field backup? Backup[]
---@field auth? fun(channel: Channel)
---@field response? fun(sock: Reader): (Session, boolean, any, boolean?)
---@field nodelay? boolean
---@field overload? fun(active: boolean)
---@field socket_read? fun(sock: Reader, size?: integer): string
---@field socket_readline? fun(sock: Reader, sep?: string): string

---@class(local) Channel
---@field connect fun(self: Channel, once?: boolean): boolean
---@field request fun(self: Channel, request: Payload, response?: Response|Session, padding?: Payload[]): any
---@field response fun(self: Channel, response: Response|Session): any
---@field close fun(self: Channel)
---@field changehost fun(self: Channel, host: string, port?: integer)
---@field changebackup fun(self: Channel, backup?: Backup[])

---@class(local) SocketChannel
---@field channel fun(desc: Options): Channel
---@field error table
local socketchannel = {}

return socketchannel
