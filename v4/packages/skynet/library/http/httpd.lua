---@meta http.httpd

---@import 'http.httpc' { Headers }

---@class(local) HttpServer
---@field read_request fun(readbytes: fun(size?: integer): string, bodylimit?: integer): (integer?, any, string?, Headers?, string?)
---@field write_response fun(writefunc: fun(content: string), statuscode: integer, bodyfunc?: string|fun(): string?, header?: Headers): (boolean, any?)
local httpd = {}

return httpd
