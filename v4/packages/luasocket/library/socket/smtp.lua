---@meta socket.smtp

---@class Socket.SMTPMessage
---@field headers? { [string]: string }
---@field body string|ltn12.Source|Socket.SMTPParts
---@field zone? string

---@class Socket.SMTPParts: Socket.SMTPMessage[]
---@field preamble? string
---@field epilogue? string

---@class Socket.SMTPMail
---@field from string
---@field rcpt string|string[]
---@field source ltn12.Source
---@field step? ltn12.Step
---@field server? string
---@field port? integer|string
---@field domain? string
---@field user? string
---@field password? string
---@field create? Socket.Create

---@class Socket.SMTPConnection
---@field tp Socket.TPConnection
local connection = {}

---@param domain? string
---@return string
function connection:greet(domain) end

---@param from string
---@return integer code
---@return string reply
function connection:mail(from) end

---@param to string
---@return integer code
---@return string reply
function connection:rcpt(to) end

---@param source ltn12.Source
---@param step? ltn12.Step
---@return integer code
---@return string reply
function connection:data(source, step) end

---@return integer code
---@return string reply
function connection:quit() end

---@return 1
function connection:close() end

---@param user string
---@param password string
---@return integer code
---@return string reply
function connection:login(user, password) end

---@param user string
---@param password string
---@return integer code
---@return string reply
function connection:plain(user, password) end

---@param user string?
---@param password string?
---@param extensions string
---@return integer
---@return string?
function connection:auth(user, password, extensions) end

---@param mail Socket.SMTPMail
function connection:send(mail) end

---@class Socket.SMTP
---@field TIMEOUT number
---@field SERVER string
---@field PORT integer
---@field DOMAIN string
---@field ZONE string
local smtp = {}

---@param message Socket.SMTPMessage
---@return ltn12.Source
function smtp.message(message) end

---@param mail Socket.SMTPMail
---@return 1? success
---@return string? err
function smtp.send(mail) end

---@param server? string
---@param port? integer|string
---@param create? Socket.Create
---@return Socket.SMTPConnection
function smtp.open(server, port, create) end

return smtp
