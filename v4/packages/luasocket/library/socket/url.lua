---@meta socket.url

---@alias Socket.HostType 'name'|'ipv4'|'ipv6'

---@class Socket.URLParts
---@field scheme? string
---@field authority? string
---@field userinfo? string
---@field user? string
---@field password? string
---@field host? string
---@field hosttype? Socket.HostType
---@field hostname? string
---@field ipv4? string
---@field ipv6? string
---@field port? string|integer
---@field path? string
---@field params? string
---@field query? string
---@field fragment? string

---@class Socket.URLPath: string[]
---@field is_absolute? 1
---@field is_directory? 1

---@class Socket.URL
---@field _VERSION string
local url = {}

---@param content string
---@return string
function url.escape(content) end

---@param content string
---@return string
function url.unescape(content) end

---@param host string
---@return Socket.HostType kind
---@return string host
function url.classify_host(host) end

---@param address string
---@param default? Socket.URLParts
---@return Socket.URLParts? parts
---@return string? err
function url.parse(address, default) end

---@param parts Socket.URLParts
---@return string
function url.build(parts) end

---@param base string|Socket.URLParts
---@param relative string
---@return string
function url.absolute(base, relative) end

---@param path string
---@return Socket.URLPath
function url.parse_path(path) end

---@param segments Socket.URLPath
---@param unsafe? boolean
---@return string
function url.build_path(segments, unsafe) end

return url
