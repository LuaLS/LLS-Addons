---@meta socket.http

---@alias Socket.HTTPHeaders { [string]: string }
---@alias Socket.RequestHeaders { [string]: string|number }

---@class Socket.HTTPRequest: Socket.URLParts
---@field url? string
---@field uri? string
---@field method? string
---@field headers? Socket.RequestHeaders
---@field source? ltn12.Source
---@field sink? ltn12.Sink
---@field step? ltn12.Step
---@field proxy? string
---@field redirect? boolean
---@field maxredirects? integer|false
---@field create? Socket.Create

---@class Socket.HTTPForm: Socket.HTTPRequest
---@field target string[]

---@class Socket.HTTPConnection
local connection = {}

---@param method string
---@param uri string
---@return integer
function connection:sendrequestline(method, uri) end

---@param headers Socket.RequestHeaders
---@return 1
function connection:sendheaders(headers) end

---@param headers Socket.RequestHeaders
---@param source ltn12.Source
---@param step? ltn12.Step
---@return 1
function connection:sendbody(headers, source, step) end

---@return integer? code
---@return string? status
function connection:receivestatusline() end

---@return Socket.HTTPHeaders
function connection:receiveheaders() end

---@param headers Socket.HTTPHeaders
---@param sink? ltn12.Sink
---@param step? ltn12.Step
---@return 1
function connection:receivebody(headers, sink, step) end

---@param status string
---@param sink? ltn12.Sink
---@param step? ltn12.Step
---@return 1
function connection:receive09body(status, sink, step) end

---@return 1
function connection:close() end

---@class Socket.HTTP
---@field TIMEOUT number
---@field USERAGENT string
---@field PROXY? string
---@field MAXHEADERLINE integer
---@field MAXHEADERSIZE integer
---@field schemes { [string]: { port: integer, create: fun(request: Socket.HTTPRequest): Socket.Create } }
local http = {}

---The URL form collects the response body. The table form streams it to the sink.
---@overload fun(url: string, body?: string): (string?, integer|string, Socket.HTTPHeaders?, string?)
---@param request Socket.HTTPRequest
---@return 1? success
---@return integer|string codeOrError
---@return Socket.HTTPHeaders? headers
---@return string? status
function http.request(request) end

---@param url string
---@param body? string
---@return Socket.HTTPForm
function http.genericform(url, body) end

---@param host string
---@param port integer|string
---@param create? Socket.Create
---@return Socket.HTTPConnection
function http.open(host, port, create) end

return http
