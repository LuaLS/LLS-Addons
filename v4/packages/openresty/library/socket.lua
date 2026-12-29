---@meta _

---@class ngx.socket.connect_options
---@field pool? string | number
---@field pool_size? integer
---@field backlog? integer

---@alias ngx.socket.option 'keepalive' | 'reuseaddr' | 'tcp-nodelay' | 'sndbuf' | 'rcvbuf' | 'ip-transparent'
---@alias ngx.socket.read_result [string] | [nil, string, string] | [nil, string]
---@alias ngx.socket.iterator fun(size?: integer): (string?, string?, string?)

---@class ngx.socket.reader
local reader = {}

---@return ...ngx.result<integer>
function reader:getfd() end

---Read a line, all remaining data, or an exact byte count. An error may include partial data.
---@param pattern? integer | '*l' | '*a'
---@return ...ngx.socket.read_result
function reader:receive(pattern) end

---@param max integer
---@return ...ngx.result<string>
function reader:receiveany(max) end

---@param delimiter string
---@param options? { inclusive?: boolean }
---@return ...ngx.result<ngx.socket.iterator>
function reader:receiveuntil(delimiter, options) end

---@param milliseconds number
function reader:settimeout(milliseconds) end

---Set the three timeouts in milliseconds.
---@param connect number
---@param send number
---@param read number
function reader:settimeouts(connect, send, read) end

---@class ngx.socket.raw: ngx.socket.reader
local raw = {}

---Return the number of bytes sent.
---@param data ngx.output
---@return ...ngx.result<integer>
function raw:send(data) end

---@class ngx.socket.tcp: ngx.socket.raw
local tcp = {}

---@param address string
---@param port? integer
---@return ...ngx.result<true>
function tcp:bind(address, port) end

---Connect to a host and port or to a Unix socket path.
---@overload fun(self: ngx.socket.tcp, path: string, options?: ngx.socket.connect_options): ...ngx.result<1>
---@param host string
---@param port integer
---@param options? ngx.socket.connect_options
---@return ...ngx.result<1>
function tcp:connect(host, port, options) end

---@param option ngx.socket.option
---@return ...ngx.result<integer>
function tcp:getoption(option) end

---@param option ngx.socket.option
---@param value integer | boolean
---@return ...ngx.result<true>
function tcp:setoption(option, value) end

---Pass nil for both arguments to clear the client identity.
---@param cert cdata | nil
---@param pkey cdata | nil
---@return ...ngx.result<true>
function tcp:setclientcert(cert, pkey) end

---Pass false as the first argument to skip session reuse.
---@overload fun(self: ngx.socket.tcp, reused_session: false, server_name?: string, ssl_verify?: boolean, send_status_req?: boolean): ...ngx.result<true>
---@param reused_session? cdata | boolean | userdata
---@param server_name? string
---@param ssl_verify? boolean
---@param send_status_req? boolean
---@return ...ngx.result<cdata | userdata | true>
function tcp:sslhandshake(reused_session, server_name, ssl_verify, send_status_req) end

---@return ...ngx.result<1>
function tcp:close() end

---Release the connection to its pool. The idle timeout is in milliseconds.
---@param timeout? number
---@param size? integer
---@return ...ngx.result<1>
function tcp:setkeepalive(timeout, size) end

---@return ...ngx.result<integer>
function tcp:getreusedtimes() end

---@class ngx.socket.udp
local udp = {}

---@param address string
---@return ...ngx.result<1>
function udp:bind(address) end

---Choose a peer by host and port or by Unix socket path.
---@overload fun(self: ngx.socket.udp, path: string): ...ngx.result<1>
---@param host string
---@param port integer
---@return ...ngx.result<1>
function udp:setpeername(host, port) end

---@param data ngx.output
---@return ...ngx.result<1>
function udp:send(data) end

---@param size? integer
---@return ...ngx.result<string>
function udp:receive(size) end

---@param milliseconds number
function udp:settimeout(milliseconds) end

---@return ...ngx.result<1>
function udp:close() end

---@class ngx.socket
local socket = {}

---@return ngx.socket.tcp
function socket.tcp() end

---@return ngx.socket.tcp
function socket.stream() end

---@return ngx.socket.udp
function socket.udp() end

---Construct and connect a TCP socket.
---@overload fun(path: string, options?: ngx.socket.connect_options): ...ngx.result<ngx.socket.tcp>
---@param host string
---@param port integer
---@param options? ngx.socket.connect_options
---@return ...ngx.result<ngx.socket.tcp>
function socket.connect(host, port, options) end
