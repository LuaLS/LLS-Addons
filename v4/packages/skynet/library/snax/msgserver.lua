---@meta snax.msgserver

---@class(local) Config
---@field expired_number? integer
---@field login_handler function
---@field logout_handler function
---@field kick_handler function
---@field request_handler fun(username: string, message: string): string?
---@field register_handler fun(servername: string): (...any)
---@field disconnect_handler? fun(username: string)

---@class(local) MessageServer
---@field userid fun(username: string): (string, string, string)
---@field username fun(uid: string, subid: integer|string, servername: string): string
---@field logout fun(username: string)
---@field login fun(username: string, secret: string)
---@field ip fun(username: string): string?
---@field start fun(conf: Config)
local msgserver = {}

return msgserver
