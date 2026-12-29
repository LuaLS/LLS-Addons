---@meta

---@alias luvit.http.Handler fun(request: luvit.http.IncomingMessage, response: luvit.http.ServerResponse)

---@alias luvit.http.ResponseHandler fun(response: luvit.http.IncomingMessage)

---@class luvit.http.Options
---@field method? string
---@field host? string
---@field hostname? string
---@field port? integer|string
---@field path? string
---@field headers? table
---@field auth? string
---@field protocol? string
---@field [string] any

---@class luvit.http.IncomingMessage: luvit.net.Socket
---@field httpVersion string
---@field headers table
---@field method string?
---@field url string?
---@field statusCode integer?
---@field statusMessage string?
---@field socket luvit.net.Socket
local IncomingMessage = {}

---@param head table
---@param socket luvit.net.Socket
---@return luvit.http.IncomingMessage
function IncomingMessage:new(head, socket) end

---@class luvit.http.ServerResponse: luvit.stream.Writable
---@field statusCode integer
---@field headersSent boolean
---@field headers table
---@field socket luvit.net.Socket
---@field sendDate boolean
local ServerResponse = {}

---@param socket luvit.net.Socket
---@return luvit.http.ServerResponse
function ServerResponse:new(socket) end

---@param name string
---@param value string|number|string[]
function ServerResponse:setHeader(name, value) end

---@param name string
---@return any
function ServerResponse:getHeader(name) end

---@param name string
function ServerResponse:removeHeader(name) end

function ServerResponse:flushHeaders() end

---@param chunk string
---@param callback? function
---@return boolean
function ServerResponse:write(chunk, callback) end

---@param chunk? string
function ServerResponse:finish(chunk) end

---@param statusCode integer
---@param headers? table
function ServerResponse:writeHead(statusCode, headers) end

---@class luvit.http.ClientRequest: luvit.stream.Writable
---@field method string
---@field host string
---@field port integer|string
---@field socket luvit.net.Socket?
local ClientRequest = {}

---@param options luvit.http.Options
---@param callback? luvit.http.ResponseHandler
---@return luvit.http.ClientRequest
function ClientRequest:new(options, callback) end

function ClientRequest:flushHeaders() end

function ClientRequest:destroy() end

---@param data string
---@param callback? function
function ClientRequest:write(data, callback) end

---@param data? string
---@param callback? function
function ClientRequest:done(data, callback) end

---@param milliseconds integer
---@param callback? function
function ClientRequest:setTimeout(milliseconds, callback) end

---@return string
function ClientRequest.getDefaultUserAgent() end

local http = {
    IncomingMessage = IncomingMessage,
    ServerResponse = ServerResponse,
    ClientRequest = ClientRequest,
    headerMeta = {},
}

---@param listener luvit.http.Handler
---@return luvit.net.Server
function http.createServer(listener) end

---@param socket luvit.net.Socket
---@param listener luvit.http.Handler
function http.handleConnection(socket, listener) end

---@param options string|luvit.http.Options
---@return luvit.http.Options
function http.parseUrl(options) end

---@param options string|luvit.http.Options
---@param callback? luvit.http.ResponseHandler
---@return luvit.http.ClientRequest
function http.request(options, callback) end

---@param options string|luvit.http.Options
---@param callback? luvit.http.ResponseHandler
---@return luvit.http.ClientRequest
function http.get(options, callback) end

return http
