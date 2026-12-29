---@meta

---@class FiveM.Request
---@field method string
---@field path string
---@field headers table<string, string>
---@field address string
---@field setDataHandler fun(callback: fun(body: string), mode?: string)
---@field setCancelHandler fun(callback: fun())

---@class FiveM.Response
---@field writeHead fun(status: number, headers?: table<string, string>)
---@field write fun(body: string)
---@field send fun(body?: string)

---@alias FiveM.HttpCallback fun(status: number, body: string?, headers: table<string, string>, errorData: string?)
---@alias FiveM.HttpOptions { followLocation?: boolean }

---@param url string
---@param callback FiveM.HttpCallback
---@param method? string
---@param body? string
---@param headers? table
---@param options? FiveM.HttpOptions
function PerformHttpRequest(url, callback, method, body, headers, options) end

---@param url string
---@param method? string
---@param body? string
---@param headers? table
---@param options? FiveM.HttpOptions
---@return number,string?,table,string?
function PerformHttpRequestAwait(url, method, body, headers, options) end

---@param name string
---@param callback fun(data:any,reply:function)
function RegisterNUICallback(name, callback) end

---@param data table
function SendNUIMessage(data) end

json = {}

---@param value any
---@param options? table
---@return string
function json.encode(value, options) end

---@param data string
---@param position? number
---@param nullValue? any
---@param ... table
---@return any,number,string?
function json.decode(data, position, nullValue, ...) end

msgpack = {}

---@param ... any
---@return string
function msgpack.pack(...) end

---@param ... any
---@return string
function msgpack.pack_args(...) end

---@param data string
---@param offset? number
---@return any ...
function msgpack.unpack(data, offset) end
