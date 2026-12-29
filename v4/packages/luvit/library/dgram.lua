---@meta

---@class luvit.dgram.Socket: luvit.core.Emitter
local Socket = {}

---@param kind string
---@param callback? function
---@return luvit.dgram.Socket
function Socket:new(kind, callback) end

---@param port integer
---@param host? string
---@param options? table
function Socket:bind(port, host, options) end

---@return luvit.net.Address?
---@return string?
function Socket:address() end

---@param data string
---@param port integer
---@param host string
---@param callback? function
function Socket:send(data, port, host, callback) end

---@param callback? function
function Socket:close(callback) end

---@param milliseconds integer
---@param callback? function
function Socket:setTimeout(milliseconds, callback) end

---@param enabled boolean
function Socket:setBroadcast(enabled) end

---@param multicastAddress string
---@param interfaceAddress string|nil
---@param operation string
function Socket:setMembership(multicastAddress, interfaceAddress, operation) end

---@param multicastAddress string
---@param interfaceAddress? string
function Socket:addMembership(multicastAddress, interfaceAddress) end

---@param multicastAddress string
---@param interfaceAddress? string
function Socket:dropMembership(multicastAddress, interfaceAddress) end

---@param ttl integer
function Socket:setTTL(ttl) end

local dgram = { Socket = Socket }

---@param kind string
---@param callback? function
---@return luvit.dgram.Socket
function dgram.createSocket(kind, callback) end

return dgram
