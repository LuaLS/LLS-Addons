---@meta

---@type number|string
source = 0

---@class FiveM.Handler
---@field key number
---@field name string

---@param event string
---@param handler function
---@return FiveM.Handler
function AddEventHandler(event, handler) end

---@param handle FiveM.Handler
function RemoveEventHandler(handle) end

---@overload fun(event: string)
---@param event string
---@param handler function
---@return FiveM.Handler
function RegisterNetEvent(event, handler) end

---@overload fun(event: string)
---@param event string
---@param handler function
---@return FiveM.Handler
function RegisterServerEvent(event, handler) end

---@param event string
---@param ... any
function TriggerEvent(event, ...) end

---@param event string
---@param ... any
function TriggerServerEvent(event, ...) end

---@param event string
---@param target number|string
---@param ... any
function TriggerClientEvent(event, target, ...) end

---@param event string
---@param bytesPerSecond number
---@param ... any
function TriggerLatentServerEvent(event, bytesPerSecond, ...) end

---@param event string
---@param target number|string
---@param bytesPerSecond number
---@param ... any
function TriggerLatentClientEvent(event, target, bytesPerSecond, ...) end

---@class FiveM.Exports
---@overload fun(name: string, handler: function)
---@field [string] table<string, function>
exports = {}

---@class FiveM.State
---@field [string] any
local State = {}

---@param key string
---@param value any
---@param replicate boolean
function State:set(key, value, replicate) end

---@class FiveM.Entity
---@field state FiveM.State
---@field __data number

---@class FiveM.Player
---@field state FiveM.State
---@field __data number

---@type FiveM.Player
LocalPlayer = {}
---@type FiveM.State
GlobalState = {}

---@param entity Entity
---@return FiveM.Entity
function Entity(entity) end

---@param id Player|string
---@return FiveM.Player
function Player(id) end
