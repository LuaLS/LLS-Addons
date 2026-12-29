---@meta socket.headers

---@class Socket.Headers
---@field canonic { [string]: string }
local headers = {}

---@param header string
function headers.setcanonic(header) end

return headers
