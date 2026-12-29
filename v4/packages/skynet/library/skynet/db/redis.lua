---@meta skynet.db.redis

---@class(local) Config
---@field host string
---@field port? integer
---@field db? integer
---@field username? string
---@field auth? string
---@field overload? fun(active: boolean)

---@class(local) Result
---@field ok boolean
---@field out any

---@class(local) Client
---@field [string] fun(self: Client, ...: any): any
---@field disconnect fun(self: Client)
---@field exists fun(self: Client, key: string): boolean
---@field sismember fun(self: Client, key: string, value: any): boolean
---@field pipeline fun(self: Client, ops: table[], resp?: Result[]): any

---@class(local) Watch
---@field disconnect fun(self: Watch)
---@field subscribe fun(self: Watch, ...: string)
---@field unsubscribe fun(self: Watch, ...: string)
---@field psubscribe fun(self: Watch, ...: string)
---@field punsubscribe fun(self: Watch, ...: string)
---@field message fun(self: Watch): (string, string, string?)

---@class(local) Redis
---@field connect fun(db_conf: Config): Client
---@field watch fun(db_conf: Config): Watch
local redis = {}

return redis
