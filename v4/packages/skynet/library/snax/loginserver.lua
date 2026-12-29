---@meta snax.loginserver

---@class(local) Config
---@field host? string
---@field port integer|string
---@field name? string
---@field instance? integer
---@field multilogin? boolean
---@field auth_handler fun(token: string): (string, string)
---@field login_handler fun(server: string, uid: string, secret: string): any
---@field command_handler fun(command: string, ...: any): (...any)

---@param conf Config
local function login(conf) end

return login
