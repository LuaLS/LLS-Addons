---@meta

local https = {}

---@param options table
---@param listener luvit.http.Handler
---@return luvit.tls.Server
function https.createServer(options, listener) end

---@param options string|luvit.http.Options
---@param callback? luvit.http.ResponseHandler
---@return luvit.http.ClientRequest
function https.request(options, callback) end

---@param options string|luvit.http.Options
---@param callback? luvit.http.ResponseHandler
---@return luvit.http.ClientRequest
function https.get(options, callback) end

return https
