---@meta

---@alias GModHTTPHeaders table<string, string>
---@alias GModHTTPParameters table<string, string>
---@alias GModHTTPResponse fun(body: string, size: number, headers: GModHTTPHeaders, code: number)
---@alias GModHTTPFailure fun(reason: string)

---@class GModHTTPRequest
---@field url string
---@field method? string
---@field headers? GModHTTPHeaders
---@field parameters? GModHTTPParameters
---@field body? string
---@field type? string
---@field timeout? number
---@field success? fun(code: number, body: string, headers: GModHTTPHeaders)
---@field failed? GModHTTPFailure

---@param request GModHTTPRequest
---@return boolean
function HTTP(request) end

http = {}

---@param url string
---@param success? GModHTTPResponse
---@param failed? GModHTTPFailure
---@param headers? GModHTTPHeaders
function http.Fetch(url, success, failed, headers) end

---@param url string
---@param parameters GModHTTPParameters
---@param success? GModHTTPResponse
---@param failed? GModHTTPFailure
---@param headers? GModHTTPHeaders
function http.Post(url, parameters, success, failed, headers) end

cookie = {}

---@param key string
---@param value string|number|boolean
function cookie.Set(key, value) end

---@overload fun(key: string, default: string): string
---@param key string
---@param default? string
---@return string?
function cookie.GetString(key, default) end

---@overload fun(key: string, default: number): number
---@param key string
---@param default? number
---@return number?
function cookie.GetNumber(key, default) end

---@param key string
function cookie.Delete(key) end

---@alias GModSQLRow table<string, string>

sql = {}

---@param query string
---@return GModSQLRow[]|false|nil
function sql.Query(query) end

---@param query string
---@param row? number
---@return GModSQLRow|false|nil
function sql.QueryRow(query, row) end

---@param query string
---@return string|false|nil
function sql.QueryValue(query) end

---@param query string
---@param ... any
---@return table[]|false
function sql.QueryTyped(query, ...) end

---@return string
function sql.LastError() end

---@param name string
---@return boolean
function sql.TableExists(name) end

---@param name string
---@return boolean
function sql.IndexExists(name) end

---@param value string
---@param noQuotes? boolean
---@return string
function sql.SQLStr(value, noQuotes) end

function sql.Begin() end

function sql.Commit() end

---@param value string
---@param noQuotes? boolean
---@return string
function SQLStr(value, noQuotes) end
