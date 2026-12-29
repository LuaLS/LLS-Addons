---@meta http.url

---@class(local) Url
---@field parse fun(u: string): (string, string)
---@field parse_query fun(q: string): table<string, string|string[]>
local url = {}

return url
