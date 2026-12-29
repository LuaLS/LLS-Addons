---@meta skynet.db.redis.cluster

---@import 'skynet.db.redis' { Client, Watch }

---@alias(local) Listener fun(data: string, channel: string, pattern?: string)

---@class(local) Node
---@field host string
---@field port integer
---@field name? string
---@field slaves? Node[]

---@class(local) Options
---@field max_connections? integer
---@field auth? string
---@field db? integer
---@field read_slave? boolean

---@class(local) Cluster
---@field [string] fun(self: Cluster, ...: any): any
---@field startup_nodes Node[]
---@field max_connections integer
---@field connections table<string, Client>
---@field opt Options
---@field refresh_table_asap boolean
---@field slots table<integer, Node>
---@field nodes Node[]
---@field call fun(self: Cluster, command: string, ...: any): (...any)
---@field keyslot fun(self: Cluster, key: string): integer
---@field get_key_from_command fun(self: Cluster, argv: table): any
---@field set_node_name fun(self: Cluster, node: Node)
---@field initialize_slots_cache fun(self: Cluster)
---@field flush_slots_cache fun(self: Cluster)
---@field get_redis_link fun(self: Cluster, node: Node): Client
---@field get_connection fun(self: Cluster, node: Node): Client
---@field get_random_connection fun(self: Cluster): Client
---@field get_connection_by_slot fun(self: Cluster, slot: integer): Client
---@field get_watch_connection fun(self: Cluster, node: Node): Watch
---@field get_watch_connection_by_slot fun(self: Cluster, slot: integer): Watch
---@field close_existing_connection fun(self: Cluster)
---@field close_all_connection fun(self: Cluster)
---@field subscribe fun(self: Cluster, channel: string, ...: string)
---@field unsubscribe fun(self: Cluster, channel: string, ...: string)
---@field psubscribe fun(self: Cluster, pattern: string, ...: string)
---@field punsubscribe fun(self: Cluster, pattern: string, ...: string)

---@class(local) RedisCluster
---@field new fun(startup_nodes: Node|Node[], opt?: Options, onmessage?: Listener): Cluster
local cluster = {}

return cluster
