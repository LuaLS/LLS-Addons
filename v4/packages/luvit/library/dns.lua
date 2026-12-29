---@meta

---@alias luvit.dns.Server { host: string, port: integer }

---@alias luvit.dns.Callback fun(err: luvit.core.Error|string|nil, answers: table[]?)

---@class luvit.dns
---@field TYPE_A integer
---@field TYPE_NS integer
---@field TYPE_CNAME integer
---@field TYPE_PTR integer
---@field TYPE_MX integer
---@field TYPE_TXT integer
---@field TYPE_AAAA integer
---@field TYPE_SRV integer
---@field CLASS_IN integer
local dns = {}

---@param servers luvit.dns.Server[]
---@param name string
---@param dnsClass integer
---@param queryType integer
---@param callback luvit.dns.Callback|thread
function dns.query(servers, name, dnsClass, queryType, callback) end

---@param name string
---@param callback luvit.dns.Callback|thread
function dns.resolve4(name, callback) end

---@param name string
---@param callback luvit.dns.Callback|thread
function dns.resolve6(name, callback) end

---@param name string
---@param callback luvit.dns.Callback|thread
function dns.resolveSrv(name, callback) end

---@param name string
---@param callback luvit.dns.Callback|thread
function dns.resolveMx(name, callback) end

---@param name string
---@param callback luvit.dns.Callback|thread
function dns.resolveNs(name, callback) end

---@param name string
---@param callback luvit.dns.Callback|thread
function dns.resolveCname(name, callback) end

---@param name string
---@param callback luvit.dns.Callback|thread
function dns.resolveTxt(name, callback) end

---@param servers luvit.dns.Server[]
function dns.setServers(servers) end

---@param milliseconds integer
function dns.setTimeout(milliseconds) end

function dns.setDefaultTimeout() end

function dns.setDefaultServers() end

---@param options? table
---@return luvit.dns.Server[]
function dns.loadResolverWin(options) end

---@param options? table
---@return luvit.dns.Server[]
function dns.loadResolverUnix(options) end

---@param options? table
---@return luvit.dns.Server[]
function dns.loadResolver(options) end

return dns
