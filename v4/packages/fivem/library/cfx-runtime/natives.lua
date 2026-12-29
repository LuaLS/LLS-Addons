---@meta

---@return Ped
function PlayerPedId() end

---@return Player
function PlayerId() end

---@param player Player|string
---@return string
function GetPlayerName(player) end

---@param entity Entity
---@param alive? boolean
---@return vector3
function GetEntityCoords(entity, alive) end

---@return number
function GetGameTimer() end

---@param value string
---@return Hash
function GetHashKey(value) end

---@overload fun(buffer: number): (number, number)
---@return Vehicle[]
function GetAllVehicles() end

---@return Object[]
function GetAllObjects() end

---@return Ped[]
function GetAllPeds() end

---@return Player[]
function GetActivePlayers() end

---@return string[]
function GetPlayers() end

---@param pool string
---@return Entity[]
function GetGamePool(pool) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param entityType number
---@param sortByDistance boolean
---@param models? Hash[]
---@return Entity[]
function GetEntitiesInRadius(x, y, z, radius, entityType, sortByDistance, models) end

---@param key string
---@return string?
function GetResourceKvpString(key) end

---@param resource string
---@param key string
---@return string?
function GetExternalKvpString(resource, key) end

---@class FiveM.Command
---@field name string
---@field resource string
---@field arity? number

---@return FiveM.Command[]
function GetRegisteredCommands() end

---@param name string
---@param handler fun(source:number,args:string[],rawCommand:string)
---@param restricted boolean
function RegisterCommand(name, handler, restricted) end

---@param bag string
---@param key string
---@return any
function GetStateBagValue(bag, key) end

---@param keyFilter string|nil
---@param bagFilter string|nil
---@param handler fun(bagName:string,key:string,value:any,reserved:number,replicated:boolean)
---@return number
function AddStateBagChangeHandler(keyFilter, bagFilter, handler) end

---@param name string
---@param callback fun(data:any,reply:function)
function RegisterNuiCallback(name, callback) end

---@param name string
---@param callback fun(data:table,reply:function)
function RegisterRawNuiCallback(name, callback) end

---@param handler fun(request:FiveM.Request,response:FiveM.Response)
function SetHttpHandler(handler) end

---@param player string|number
---@return string[]
function GetPlayerIdentifiers(player) end

---@param player string|number
---@return string[]
function GetPlayerTokens(player) end
