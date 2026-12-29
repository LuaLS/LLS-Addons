---@meta

---@class DarkRP.Door
---@field owner? number
---@field title? string
---@field nonOwnable? boolean
---@field groupOwn? string
---@field teamOwn? table<number, boolean>
---@field allowedToOwn? table<number, boolean>
---@field extraOwners? table<number, boolean>

---@class Entity
---@field DoorData? DarkRP.Door
local Entity = {}

function Entity:drawOwnableInfo() end

---@return DarkRP.Door
function Entity:getDoorData() end

---@return boolean
function Entity:isKeysOwnable() end

---@return boolean
function Entity:isDoor() end

---@return boolean
function Entity:isKeysOwned() end

---@return Player?
function Entity:getDoorOwner() end

---@param ply Player
---@return boolean
function Entity:isMasterOwner(ply) end

---@param ply Player
---@return boolean
function Entity:isKeysOwnedBy(ply) end

---@param ply Player
---@return boolean
function Entity:isKeysAllowedToOwn(ply) end

---@return boolean?
function Entity:getKeysNonOwnable() end

---@return string?
function Entity:getKeysTitle() end

---@return string?
function Entity:getKeysDoorGroup() end

---@return table<number,boolean>?
function Entity:getKeysDoorTeams() end

---@return table<number,boolean>?
function Entity:getKeysAllowedToOwn() end

---@return table<number,boolean>?
function Entity:getKeysCoOwners() end

---@return number?
function Entity:doorIndex() end

---@return boolean?
function Entity:isLocked() end

function Entity:keysLock() end

function Entity:keysUnLock() end

---@param ply Player
function Entity:keysOwn(ply) end

---@param ply? Player
function Entity:keysUnOwn(ply) end

---@param nonOwnable boolean
function Entity:setKeysNonOwnable(nonOwnable) end

---@param title string?
function Entity:setKeysTitle(title) end

---@param group string?
function Entity:setDoorGroup(group) end

---@param team number
function Entity:addKeysDoorTeam(team) end

---@param team number
function Entity:removeKeysDoorTeam(team) end

function Entity:removeAllKeysDoorTeams() end

---@param ply Player
function Entity:addKeysAllowedToOwn(ply) end

---@param ply Player
function Entity:removeKeysAllowedToOwn(ply) end

function Entity:removeAllKeysAllowedToOwn() end

---@param ply Player
function Entity:addKeysDoorOwner(ply) end

---@param ply Player
function Entity:removeKeysDoorOwner(ply) end

function Entity:removeAllKeysExtraOwners() end

function Entity:removeDoorData() end

---@return boolean
function Entity:isMoneyBag() end


---@param name string
---@param writeFn function
---@param readFn function
function DarkRP.registerDoorVar(name, writeFn, readFn) end

---@return table[]
function DarkRP.getDoorVars() end

---@return table<string,table>
function DarkRP.getDoorVarsByName() end

---@param name string
---@param value any
function DarkRP.writeNetDoorVar(name, value) end

---@return string,any
function DarkRP.readNetDoorVar() end

---@param index number
---@return number?
function DarkRP.doorToEntIndex(index) end

---@param index number
---@return Entity
function DarkRP.doorIndexToEnt(index) end

---@param door Entity
---@param member string
function DarkRP.updateDoorData(door, member) end
