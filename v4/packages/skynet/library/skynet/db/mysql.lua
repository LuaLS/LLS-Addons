---@meta skynet.db.mysql

---@import 'skynet.socketchannel' { Channel }

---@class(local) Options
---@field host string
---@field port? integer
---@field database? string
---@field user? string
---@field password? string
---@field charset? string
---@field compact_arrays? boolean
---@field max_packet_size? integer
---@field on_connect? fun(db: Connection)
---@field overload? fun(active: boolean)

---@class(local) Status
---@field badresult? true
---@field err? string
---@field errno? integer
---@field sqlstate? string
---@field warning_count? integer

---@class(local) Column
---@field name string
---@field type integer
---@field is_signed? true

---@class(local) Statement: Status
---@field prepare_id? integer
---@field field_count? integer
---@field param_count? integer
---@field params? Column[]
---@field fields? Column[]

---@class(local) Result: Status
---@field [integer] table
---@field affected_rows? integer
---@field insert_id? integer
---@field server_status? integer
---@field message? string
---@field multiresultset? true
---@field mulitresultset? true

---@class(local) Connection: MySQL
---@field compact? boolean
---@field sockchannel Channel

---@class(local) MySQL
---@field _VERSION string
---@field connect fun(opts: Options): Connection
---@field quote_sql_str fun(str: string): string
---@field disconnect fun(self: Connection)
---@field query fun(self: Connection, query: string): Result
---@field prepare fun(self: Connection, sql: string): Statement
---@field execute fun(self: Connection, stmt: Statement, ...: any): Result
---@field stmt_reset fun(self: Connection, stmt: Statement): Result
---@field stmt_close fun(self: Connection, stmt: Statement)
---@field ping fun(self: Connection): Result
---@field server_ver fun(self: Connection): string
---@field set_compact_arrays fun(self: Connection, value: boolean)
local mysql = {}

return mysql
