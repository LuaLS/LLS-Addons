---@meta

---@class ccTweaked.http.SocketOptions
---@field url string
---@field headers? table<string,string>
---@field timeout? number

---@class ccTweaked.http.Options
---@field url string
---@field headers? table<string,string>
---@field timeout? number
---@field body? string
---@field method? string
---@field redirect? boolean
---@field binary? boolean

---@class ccTweaked.http.Response
local Response = {}

---@overload fun(count: integer): string?
---@return string|integer|nil
function Response.read() end

---@return string?
function Response.readAll() end

---@param withTrailing? boolean
---@return string?
function Response.readLine(withTrailing) end

function Response.close() end

---@return integer,string
function Response.getResponseCode() end

---@return table<string,string>
function Response.getResponseHeaders() end

---@class ccTweaked.http.WebSocket
local WebSocket = {}

---@param message string
---@param binary? boolean
function WebSocket.send(message, binary) end

---@param timeout? number
---@return ...([string,boolean]|[nil,string])
function WebSocket.receive(timeout) end

---@return table<string,string>
function WebSocket.getResponseHeaders() end

function WebSocket.close() end

http = {}

---@overload fun(options: ccTweaked.http.Options): (...([ccTweaked.http.Response]|[nil,string,ccTweaked.http.Response?]))
---@param url string
---@param headers? table<string,string>
---@param binary? boolean
---@return ...([ccTweaked.http.Response]|[nil,string,ccTweaked.http.Response?])
function http.get(url, headers, binary) end

---@overload fun(options: ccTweaked.http.Options): (...([ccTweaked.http.Response]|[nil,string,ccTweaked.http.Response?]))
---@param url string
---@param body string
---@param headers? table<string,string>
---@param binary? boolean
---@return ...([ccTweaked.http.Response]|[nil,string,ccTweaked.http.Response?])
function http.post(url, body, headers, binary) end

---@overload fun(options: ccTweaked.http.Options): (...([true]|[false,string]))
---@param url string
---@param body? string
---@param headers? table<string,string>
---@param binary? boolean
---@return ...([true]|[false,string])
function http.request(url, body, headers, binary) end

---@param url string
---@return ...([true]|[false,string])
function http.checkURL(url) end

---@param url string
---@return ...([true]|[false,string])
function http.checkURLAsync(url) end

---@overload fun(options: ccTweaked.http.SocketOptions): (...([ccTweaked.http.WebSocket]|[false,string]))
---@param url string
---@param headers? table<string,string>
---@return ...([ccTweaked.http.WebSocket]|[false,string])
function http.websocket(url, headers) end

---@overload fun(options: ccTweaked.http.SocketOptions): (...([true]|[false,string]))
---@param url string
---@param headers? table<string,string>
---@return ...([true]|[false,string])
function http.websocketAsync(url, headers) end

rednet = {}

---@param modem string
function rednet.open(modem) end

---@param modem? string
function rednet.close(modem) end

---@param modem? string
---@return boolean
function rednet.isOpen(modem) end

---@param recipient integer
---@param message any
---@param protocol? string
---@return boolean
function rednet.send(recipient, message, protocol) end

---@param message any
---@param protocol? string
function rednet.broadcast(message, protocol) end

---@overload fun(timeout: number): (...([integer,any,string?]|[nil]))
---@param protocol? string
---@param timeout? number
---@return ...([integer,any,string?]|[nil])
function rednet.receive(protocol, timeout) end

---@param protocol string
---@param hostname string
function rednet.host(protocol, hostname) end

---@param protocol string
function rednet.unhost(protocol) end

---@param protocol string
---@param hostname? string
---@param timeout? number
---@return integer?,...integer
function rednet.lookup(protocol, hostname, timeout) end

function rednet.run() end

rednet.CHANNEL_BROADCAST = 65535
rednet.CHANNEL_REPEAT = 65533
rednet.MAX_ID_CHANNELS = 65500

gps = {}

---@param timeout? number
---@param debug? boolean
---@return ...([number,number,number]|[nil])
function gps.locate(timeout, debug) end

gps.CHANNEL_GPS = 65534
