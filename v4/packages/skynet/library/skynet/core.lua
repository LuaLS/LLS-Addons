---@meta skynet.core

---@import 'skynet' { Address, SendResult }

---@overload fun(dest: Address, type: integer, session: integer?, msg: string, size?: integer): SendResult
---@param dest Address
---@param type integer
---@param session integer?
---@param msg userdata
---@param size integer
---@return SendResult
local function send(dest, type, session, msg, size) end

---@overload fun(dest: Address, source: integer, type: integer, session: integer?, msg: string, size?: integer): SendResult
---@param dest Address
---@param source integer
---@param type integer
---@param session integer?
---@param msg userdata
---@param size integer
---@return SendResult
local function redirect(dest, source, type, session, msg, size) end

---@overload fun(msg: string, size?: integer): (...any)
---@param msg userdata
---@param size integer
---@return ...any
local function unpack(msg, size) end

---@overload fun(msg: string, size?: integer)
---@param msg userdata
---@param size integer
local function trash(msg, size) end

---@overload fun(tag: string, message: string, co: thread, level?: integer)
---@param tag string
---@param message string
---@param level? integer
local function logTrace(tag, message, level) end

---@class(local) Core
---@field send $send
---@field redirect $redirect
---@field genid fun(): integer
---@field command fun(cmd: string, param?: string): string?
---@field intcommand fun(cmd: string, param?: integer|string): number?
---@field addresscommand fun(cmd: string, param?: string): integer?
---@field error fun(...: any)
---@field harbor fun(handle: integer): (integer, boolean)
---@field callback fun(func: fun(type: integer, msg: userdata, size: integer, session: integer, source: integer), forward?: boolean)
---@field trace $logTrace
---@field pack fun(...: any): (userdata, integer)
---@field packstring fun(...: any): string
---@field unpack $unpack
---@field trash $trash
---@field tostring fun(msg: userdata, size: integer): string
---@field now fun(): integer
---@field hpc fun(): integer
local core = {}

return core
