---@meta skynet.stm

---@class(local) Writer: userdata
---@overload fun(data: string|userdata, size?: integer)

---@class(local) Reader: userdata
---@overload fun(callback: fun(msg: userdata, size: integer, context: any): (...any), context?: any): (boolean, ...any)

---@class(local) SharedMemory
---@field new fun(data: string|userdata, size?: integer): Writer
---@field copy fun(writer: Writer): userdata
---@field newcopy fun(pointer: userdata): Reader
local stm = {}

return stm
