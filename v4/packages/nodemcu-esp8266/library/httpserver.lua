---@meta

--=== httpserver ===

---@class(local) httpserver.Request
---@field conn socket
---@field method string
---@field url string
---@field onheader? fun(self: httpserver.Request, name: string, value: string)
---@field ondata? fun(self: httpserver.Request, chunk?: string)

---@class(local) httpserver.Response
local response = {}

---@param name string
---@param value string
function response:send_header(name, value) end

---@param data? string
---@param status? integer
function response:send(data, status) end

---@param data? string
---@param status? integer
function response:finish(data, status) end

---@class httpserver
local httpserver = {}

---Function to start HTTP server.
---@param port integer @Port number for HTTP server. Most HTTP servers listen at port 80.
---@param handler fun(req: httpserver.Request, res: httpserver.Response) @"callback function for when HTTP request was made.  \n Callback function handler(req, res) has 2 arguments: `req` (request) and `res` (response)."
---@return server @net.server sub module.
function httpserver.createServer(port, handler) end

return httpserver
