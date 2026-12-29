---@meta

---@alias SQLiteStatusCode 0|1|2|3|4|5|6|7|8|9|10|11|12|13|14|15|16|17|18|19|20|21|22|23|24|25|26|27|28|100|101
---@alias SQLiteValue number|string|nil
---@alias SQLiteStatement SQLiteStatment
---@alias(local) SQLiteBinding SQLiteValue|boolean
---@alias(local) SQLiteOpenResult [SQLiteDatabase] | [nil, SQLiteStatusCode, string]
---@alias(local) SQLiteExecCallback fun(data: any, count: integer, values: (string|nil)[], names: string[]): integer
---@alias(local) SQLiteFunction fun(context: SQLiteContext, ...: SQLiteValue)
---@alias(local) SQLiteRowIterator fun(statement: SQLiteStatment): SQLiteValue[]?
---@alias(local) SQLiteNamedIterator fun(statement: SQLiteStatment): table<string, SQLiteValue>?
---@alias(local) SQLiteUnpackedIterator fun(statement: SQLiteStatment): (...SQLiteValue[])

---@class SQLiteModule
---@field OK 0
---@field ERROR 1
---@field INTERNAL 2
---@field PERM 3
---@field ABORT 4
---@field BUSY 5
---@field LOCKED 6
---@field NOMEM 7
---@field READONLY 8
---@field INTERRUPT 9
---@field IOERR 10
---@field CORRUPT 11
---@field NOTFOUND 12
---@field FULL 13
---@field CANTOPEN 14
---@field PROTOCOL 15
---@field EMPTY 16
---@field SCHEMA 17
---@field TOOBIG 18
---@field CONSTRAINT 19
---@field MISMATCH 20
---@field MISUSE 21
---@field NOLFS 22
---@field FORMAT 24
---@field NOTADB 26
---@field RANGE 25
---@field ROW 100
---@field DONE 101
---@field INTEGER 1
---@field FLOAT 2
---@field TEXT 3
---@field BLOB 4
---@field NULL 5
---@field CREATE_INDEX 1
---@field CREATE_TABLE 2
---@field CREATE_TEMP_INDEX 3
---@field CREATE_TEMP_TABLE 4
---@field CREATE_TEMP_TRIGGER 5
---@field CREATE_TEMP_VIEW 6
---@field CREATE_TRIGGER 7
---@field CREATE_VIEW 8
---@field DELETE 9
---@field DROP_INDEX 10
---@field DROP_TABLE 11
---@field DROP_TEMP_INDEX 12
---@field DROP_TEMP_TABLE 13
---@field DROP_TEMP_TRIGGER 14
---@field DROP_TEMP_VIEW 15
---@field DROP_TRIGGER 16
---@field DROP_VIEW 17
---@field INSERT 18
---@field PRAGMA 19
---@field READ 20
---@field SELECT 21
---@field TRANSACTION 22
---@field UPDATE 23
---@field ATTACH 24
---@field DETACH 25
---@field ALTER_TABLE 26
---@field REINDEX 27
---@field ANALYZE 28
---@field CREATE_VTABLE 29
---@field DROP_VTABLE 30
---@field FUNCTION 31
---@field SAVEPOINT 32
---@field OPEN_READONLY 1
---@field OPEN_READWRITE 2
---@field OPEN_CREATE 4
---@field OPEN_URI 64
---@field OPEN_MEMORY 128
---@field OPEN_NOMUTEX 32768
---@field OPEN_FULLMUTEX 65536
---@field OPEN_SHAREDCACHE 131072
---@field OPEN_PRIVATECACHE 262144
local sqlite3 = {}

---Get the SQLite engine version.
---@return string
function sqlite3.version() end

---Get the Lua binding version.
---@return string
function sqlite3.lversion() end

---Check whether the SQL input ends in a complete statement.
---@param sql string
---@return boolean
function sqlite3.complete(sql) end

---Read the previous temporary directory and optionally replace it.
---@param path? string
---@return string?
function sqlite3.temp_directory(path) end

---Open a database using a combination of OPEN flags.
---@param filename string
---@param flags? integer
---@return ...SQLiteOpenResult
function sqlite3.open(filename, flags) end

---Create an in-memory database.
---@return ...SQLiteOpenResult
function sqlite3.open_memory() end

---Wrap a live SQLite connection pointer.
---@param pointer userdata
---@return SQLiteDatabase
function sqlite3.open_ptr(pointer) end

---Start copying a schema into another connection.
---@param destination SQLiteDatabase
---@param destinationName string
---@param source SQLiteDatabase
---@param sourceName string
---@return ...([SQLiteBackup] | [])
function sqlite3.backup_init(destination, destinationName, source, sourceName) end

---@class SQLiteBackup: userdata
local backup = {}

---Copy up to the given number of pages, or all remaining pages for a negative count.
---@param pages integer
---@return SQLiteStatusCode
function backup:step(pages) end

---Get the remaining page count.
---@return integer
function backup:remaining() end

---Get the page count seen by the latest step.
---@return integer
function backup:pagecount() end

---Release the backup handle.
---@return SQLiteStatusCode
function backup:finish() end

---@class SQLiteContext: userdata
local context = {}

---Get the value provided when registering the function.
---@return any
function context:user_data() end

---Read the state of this aggregate.
---@return any
function context:get_aggregate_data() end

---Replace the state of this aggregate.
---@param value any
function context:set_aggregate_data(value) end

---Count calls to the aggregate step.
---@return integer
function context:aggregate_count() end

---Set the SQL result, defaulting to NULL.
---@param value? SQLiteValue
function context:result(value) end

---Return SQL NULL.
function context:result_null() end

---Set the SQL result as number.
---@param value number
function context:result_number(value) end

---Set the SQL result as double.
---@param value number
function context:result_double(value) end

---Set the SQL result as int.
---@param value integer
function context:result_int(value) end

---Set the SQL result as text.
---@param value string
function context:result_text(value) end

---Set the SQL result as blob.
---@param value string
function context:result_blob(value) end

---Report a SQL function error.
---@param message string
function context:result_error(message) end

---@class SQLiteStatment: userdata
local statement = {}

---Check whether the handle is still open.
---@return boolean
function statement:isopen() end

---Get the last inserted row ID, using a string if it cannot be represented exactly.
---@return integer|string
function statement:last_insert_rowid() end

---Advance to the next row or completion status.
---@return SQLiteStatusCode
function statement:step() end

---Rewind execution and retain bindings.
---@return SQLiteStatusCode
function statement:reset() end

---Release the prepared statement.
---@return SQLiteStatusCode
function statement:finalize() end

---Count the result columns.
---@return integer
function statement:columns() end

---Get the highest parameter index.
---@return integer
function statement:bind_parameter_count() end

---Look up a one-based parameter index. Anonymous parameters have no name.
---@param index integer
---@return string?
function statement:bind_parameter_name(index) end

---Bind a value at a one-based parameter index.
---@param index integer
---@param value SQLiteBinding
---@return SQLiteStatusCode
function statement:bind(index, value) end

---Bind binary data at a one-based parameter index.
---@param index integer
---@param value string
---@return SQLiteStatusCode
function statement:bind_blob(index, value) end

---Bind values in parameter order.
---@param ... SQLiteBinding
---@return SQLiteStatusCode
function statement:bind_values(...) end

---Bind named or numbered parameters from a table.
---@param values table<string|integer, SQLiteBinding>
---@return SQLiteStatusCode
function statement:bind_names(values) end

---Read the column value at a zero-based index.
---@param index integer
---@return SQLiteValue
function statement:get_value(index) end

---Read column values in index order.
---@return SQLiteValue[]
function statement:get_values() end

---Read column values in index order.
---@return SQLiteValue[]
function statement:idata() end

---Return column values as separate results.
---@return ...: SQLiteValue
function statement:get_uvalues() end

---Read column values keyed by name.
---@return table<string, SQLiteValue>
function statement:get_named_values() end

---Read column values keyed by name.
---@return table<string, SQLiteValue>
function statement:data() end

---Read the column name at a zero-based index.
---@param index integer
---@return string
function statement:get_name(index) end

---Read column names in index order.
---@return string[]
function statement:get_names() end

---Read column names in index order.
---@return string[]
function statement:inames() end

---Return column names as separate results.
---@return ...: string
function statement:get_unames() end

---Read the column type at a zero-based index.
---@param index integer
---@return string?
function statement:get_type(index) end

---Read column types in index order.
---@return (string?)[]
function statement:get_types() end

---Read column types in index order.
---@return (string?)[]
function statement:itypes() end

---Return column types as separate results.
---@return ...: string?
function statement:get_utypes() end

---Read column types keyed by name.
---@return table<string, string?>
function statement:get_named_types() end

---Read column types keyed by name.
---@return table<string, string?>
function statement:type() end

---Iterate over indexed rows.
---@return SQLiteRowIterator, SQLiteStatment
function statement:rows() end

---Iterate over rows keyed by column name.
---@return SQLiteNamedIterator, SQLiteStatment
function statement:nrows() end

---Iterate over individual column values.
---@return SQLiteUnpackedIterator, SQLiteStatment
function statement:urows() end

---@class SQLiteDatabase: userdata
local database = {}

---Check whether the handle is still open.
---@return boolean
function database:isopen() end

---Get the last inserted row ID, using a string if it cannot be represented exactly.
---@return integer|string
function database:last_insert_rowid() end

---Count changes made by the last write.
---@return integer
function database:changes() end

---Count changes made through this connection.
---@return integer
function database:total_changes() end

---Get the latest result code.
---@return SQLiteStatusCode
function database:errcode() end

---Get the latest result code.
---@return SQLiteStatusCode
function database:error_code() end

---Get the latest error message.
---@return string
function database:errmsg() end

---Get the latest error message.
---@return string
function database:error_message() end

---Request cancellation of ongoing work.
function database:interrupt() end

---Get the file backing a schema.
---@param schema string
---@return string?
function database:db_filename(schema) end

---Register a scalar SQL function.
---@param name string
---@param arity integer
---@param callback SQLiteFunction
---@param data? any
---@return boolean
function database:create_function(name, arity, callback, data) end

---Register step and final callbacks for an aggregate.
---@param name string
---@param arity integer
---@param step SQLiteFunction
---@param finish fun(context: SQLiteContext)
---@param data? any
---@return boolean
function database:create_aggregate(name, arity, step, finish, data) end

---Register a string comparison or remove it with nil.
---@param name string
---@param compare? fun(left: string, right: string): integer
function database:create_collation(name, compare) end

---Load an extension or disable extension loading when no path is given.
---@param path? string
---@param entryPoint? string
---@return ...([true] | [false, string?])
function database:load_extension(path, entryPoint) end

---Set the lock wait timeout in milliseconds.
---@param milliseconds integer
function database:busy_timeout(milliseconds) end

---Observe SQL execution.
---@param callback? fun(data: any, sql: string)
---@param data? any
function database:trace(callback, data) end

---Observe inserts, updates and deletes.
---@param callback? fun(data: any, operation: integer, schema: string, name: string, rowid: integer|string)
---@param data? any
function database:update_hook(callback, data) end

---Return true from the callback to veto a commit.
---@param callback? fun(data: any): boolean?
---@param data? any
function database:commit_hook(callback, data) end

---Observe rollbacks.
---@param callback? fun(data: any)
---@param data? any
function database:rollback_hook(callback, data) end

---Return true from the callback to retry a lock.
---@param callback? fun(data: any, attempts: integer): boolean?
---@param data? any
function database:busy_handler(callback, data) end

---Install an instruction counter callback or clear it without arguments.
---@overload fun(self: SQLiteDatabase, instructions?: nil)
---@param instructions integer
---@param callback fun(data: any): boolean?
---@param data? any
function database:progress_handler(instructions, callback, data) end

---Compile one statement, returning the unused SQL on success or a status code on failure.
---@param sql string
---@return ...([SQLiteStatment, string] | [nil, SQLiteStatusCode])
function database:prepare(sql) end

---Execute SQL and optionally process each row as text. Return zero from the callback to continue.
---@param sql string
---@param callback? SQLiteExecCallback
---@param data? any
---@return SQLiteStatusCode
function database:exec(sql, callback, data) end

---Execute SQL and optionally process each row as text. Return zero from the callback to continue.
---@param sql string
---@param callback? SQLiteExecCallback
---@param data? any
---@return SQLiteStatusCode
function database:execute(sql, callback, data) end

---Iterate over indexed rows.
---@param sql string
---@return SQLiteRowIterator, SQLiteStatment
function database:rows(sql) end

---Iterate over rows keyed by column name.
---@param sql string
---@return SQLiteNamedIterator, SQLiteStatment
function database:nrows(sql) end

---Iterate over individual column values.
---@param sql string
---@return SQLiteUnpackedIterator, SQLiteStatment
function database:urows(sql) end

---Finalize statements, optionally restricting cleanup to temporary iterators.
---@param temporaryOnly? boolean
function database:close_vm(temporaryOnly) end

---Get the native connection pointer.
---@return userdata
function database:get_ptr() end

---Close the database connection.
---@return SQLiteStatusCode
function database:close() end

return sqlite3
