---@meta skynet.db.mongo

---@class(local) Server
---@field host string
---@field port? integer
---@field username? string
---@field password? string
---@field authmod? string
---@field authdb? string

---@alias(local) Config Server|{ rs: Server[], overload?: fun(overloaded: boolean) }

---@class(local) Client
---@field [string] Database
---@field host string
---@field port integer
---@field getDB fun(self: Client, dbname: string): Database
---@field disconnect fun(self: Client)
---@field genId fun(self: Client): integer
---@field runCommand fun(self: Client, ...: any): table
---@field logout fun(self: Client)

---@class(local) Database
---@field [string] Collection
---@field name string
---@field connection Client
---@field auth fun(self: Database, user: string, pass: string): any
---@field runCommand fun(self: Database, cmd: string, cmd_v?: any, ...: any): table
---@field send_command fun(self: Database, cmd: string, cmd_v?: any, ...: any): table
---@field getCollection fun(self: Database, collection: string): Collection

---@class(local) Collection
---@field name string
---@field database Database
---@field getCollection fun(self: Collection, collection: string): Collection
---@field insert fun(self: Collection, doc: table)
---@field safe_insert fun(self: Collection, doc: table): (boolean, string?, table)
---@field raw_safe_insert fun(self: Collection, doc: userdata|table): (boolean, string?, table)
---@field batch_insert fun(self: Collection, docs: table[])
---@field insert_many fun(self: Collection, docs: table[])
---@field safe_batch_insert fun(self: Collection, docs: table[]): (boolean, string?, table)
---@field safe_insert_many fun(self: Collection, docs: table[]): (boolean, string?, table)
---@field update fun(self: Collection, query: table, update: table, upsert?: boolean, multi?: boolean)
---@field safe_update fun(self: Collection, query: table, update: table, upsert?: boolean, multi?: boolean): (boolean, string?, table)
---@field raw_safe_update fun(self: Collection, update: userdata|table): (boolean, string?, table)
---@field batch_update fun(self: Collection, updates: table[])
---@field safe_batch_update fun(self: Collection, updates: table[]): (boolean, string?, table)
---@field delete fun(self: Collection, query: table, single?: boolean)
---@field safe_delete fun(self: Collection, query: table, single?: boolean): (boolean, string?, table)
---@field raw_safe_delete fun(self: Collection, delete: userdata|table): (boolean, string?, table)
---@field safe_batch_delete fun(self: Collection, deletes: table[], single?: boolean): (boolean, string?, table)
---@field findOne fun(self: Collection, query?: table, projection?: table): table?
---@field find fun(self: Collection, query?: table, projection?: table): Cursor
---@field createIndex fun(self: Collection, key: string|table, option?: table): table
---@field ensureIndex fun(self: Collection, key: string|table, option?: table): table
---@field createIndexes fun(self: Collection, ...: table): table
---@field drop fun(self: Collection): table
---@field dropIndex fun(self: Collection, indexName: string): table
---@field findAndModify fun(self: Collection, doc: table): table
---@field aggregate fun(self: Collection, pipeline: table[], options?: table): Cursor

---@class(local) Cursor
---@field sort fun(self: Cursor, key: string|table, key_v?: integer, ...: any): Cursor
---@field skip fun(self: Cursor, amount: integer): Cursor
---@field limit fun(self: Cursor, amount: integer): Cursor
---@field hint fun(self: Cursor, indexName: string): Cursor
---@field maxTimeMS fun(self: Cursor, ms: integer): Cursor
---@field count fun(self: Cursor, with_limit_and_skip?: boolean): integer
---@field hasNext fun(self: Cursor): boolean
---@field next fun(self: Cursor): table
---@field close fun(self: Cursor)

---@class(local) Mongo
---@field client fun(conf: Config): Client
local mongo = {}

return mongo
