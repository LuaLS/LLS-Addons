---@meta

socket = {}

---@param host string
---@param port number
---@param backlog? number
---@return ...([table]|[nil,string])
function socket.bind(host, port, backlog) end

---@param addr string|number
---@param port number
---@param laddr? string|number
---@param lport? number
---@param family? string
---@return ...([table]|[nil,string])
function socket.connect(addr, port, laddr, lport, family) end

---@param addr string|number
---@param port number
---@param laddr? string|number
---@param lport? number
---@return ...([table]|[nil,string])
function socket.connect4(addr, port, laddr, lport) end

---@param addr string|number
---@param port number
---@param laddr? string|number
---@param lport? number
---@return ...([table]|[nil,string])
function socket.connect6(addr, port, laddr, lport) end

---@return ...([table]|[nil,string])
function socket.tcp() end

---@return ...([table]|[nil,string])
function socket.tcp4() end

---@return ...([table]|[nil,string])
function socket.tcp6() end

---@return ...([table]|[nil,string])
function socket.udp() end

---@return ...([table]|[nil,string])
function socket.udp4() end

---@return ...([table]|[nil,string])
function socket.udp6() end
