---@meta socket.ftp

---@class Socket.FTPOptions: Socket.URLParts
---@field url? string
---@field type? 'a'|'i'
---@field create? Socket.Create
---@field step? ltn12.Step

---@class Socket.FTPDownload: Socket.FTPOptions
---@field sink ltn12.Sink
---@field command? string
---@field argument? string

---@class Socket.FTPUpload: Socket.FTPOptions
---@field source ltn12.Source
---@field command? string
---@field argument? string

---@class Socket.FTPCommand: Socket.FTPOptions
---@field command string|string[]
---@field argument? string|string[]
---@field check? Socket.ReplyCheck|Socket.ReplyCheck[]

---@class Socket.FTPConnection
---@field tp Socket.TPConnection
local connection = {}

function connection:portconnect() end

function connection:pasvconnect() end

---@param user? string
---@param password? string
---@return 1
function connection:login(user, password) end

---@return string address
---@return integer port
function connection:pasv() end

---@return string address
---@return integer port
function connection:epsv() end

---@param address? string
---@param port? integer
---@return 1
function connection:port(address, port) end

---@param family? string
---@param address? string
---@param port? integer
---@return 1
function connection:eprt(family, address, port) end

---@param request Socket.FTPUpload
---@return integer bytes
function connection:send(request) end

---@param request Socket.FTPDownload
---@return 1
function connection:receive(request) end

---@param dir string
---@return 1
function connection:cwd(dir) end

---@param mode string
---@return 1
function connection:type(mode) end

---@return 1
function connection:greet() end

---@return 1
function connection:quit() end

---@return 1
function connection:close() end

---@class Socket.FTP
---@field TIMEOUT number
---@field USER string
---@field PASSWORD string
local ftp = {}

---@overload fun(url: string): (string?, string?)
---@param request Socket.FTPDownload
---@return 1? success
---@return string? err
function ftp.get(request) end

---@overload fun(url: string, content: string): (integer?, string?)
---@param request Socket.FTPUpload
---@return integer? bytes
---@return string? err
function ftp.put(request) end

---@param request Socket.FTPCommand
---@return 1? success
---@return string? err
function ftp.command(request) end

---@param url string
---@return Socket.FTPOptions
function ftp.genericform(url) end

---@param server string
---@param port? integer|string
---@param create? Socket.Create
---@return Socket.FTPConnection
function ftp.open(server, port, create) end

return ftp
