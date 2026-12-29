---@meta

---@class luvit.tls.Socket: luvit.net.Socket
local TLSSocket = {}

---@param socket luvit.net.Socket|nil
---@param options table
---@return luvit.tls.Socket
function TLSSocket:new(socket, options) end

---@return string
function TLSSocket:version() end

---@return any
function TLSSocket:getPeerCertificate() end

---@param hosts table
function TLSSocket:sni(hosts) end

---@param callback? function
function TLSSocket:flush(callback) end

---@class luvit.tls.Server: luvit.net.Server
local Server = {}

---@param hosts table
function Server:sni(hosts) end

---@class luvit.tls
---@field TLSSocket luvit.tls.Socket
---@field DEFAULT_SECUREPROTOCOL string
---@field isLibreSSL boolean
---@field isTLSv1_3 boolean
local tls = {}

---@param options table
---@param context? any
---@return any
function tls.createCredentials(options, context) end

---@param options table
---@param callback? function
---@return luvit.tls.Socket
function tls.connect(options, callback) end

---@param options table
---@param callback fun(socket:luvit.tls.Socket,err:any)
---@return luvit.tls.Server
function tls.createServer(options, callback) end

return tls
