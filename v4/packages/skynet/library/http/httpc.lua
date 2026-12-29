---@meta http.httpc

---@alias(local) Headers table<string, string|string[]>

---@class(local) Stream
---@overload fun(): (string?, Stream)
---@field status integer
---@field header Headers
---@field connected? boolean
---@field padding fun(self: Stream): (string?, Stream)
---@field close fun(self: Stream)

---@class(local) HttpClient
---@field timeout? integer
---@field dns fun(server: string, port?: integer)
---@field request fun(method: string, hostname: string, url: string, recvheader?: Headers, header?: Headers, content?: string): (integer, string)
---@field head fun(hostname: string, url: string, recvheader?: Headers, header?: Headers, content?: string): integer
---@field request_stream fun(method: string, hostname: string, url: string, recvheader?: Headers, header?: Headers, content?: string): Stream
---@field get fun(hostname: string, url: string, recvheader?: Headers, header?: Headers, content?: string): (integer, string)
---@field post fun(host: string, url: string, form: table<string, string|number>, recvheader?: Headers): (integer, string)
local httpc = {}

return httpc
