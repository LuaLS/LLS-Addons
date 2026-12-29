---@meta

---@class DarkRP.Hit
---@field customer Player
---@field target Player
---@field price number

---@class DarkRP.PlayerData
---@field rpname? string
---@field wallet? number
---@field salary? number
---@field uid? string

---@class Player
local Player = {}

---@overload fun(name: 'money'|'salary'|'hitPrice'|'lastHitTime'|'Energy'): number?
---@overload fun(name: 'money'|'salary'|'hitPrice'|'lastHitTime'|'Energy', fallback: number): number
---@overload fun<T>(name: 'money'|'salary'|'hitPrice'|'lastHitTime'|'Energy', fallback: T): number|T
---@overload fun(name: 'rpname'|'job'|'wantedReason'|'agenda'): string?
---@overload fun(name: 'rpname'|'job'|'wantedReason'|'agenda', fallback: string): string
---@overload fun<T>(name: 'rpname'|'job'|'wantedReason'|'agenda', fallback: T): string|T
---@overload fun(name: 'HasGunlicense'|'Arrested'|'wanted'|'AFK'|'AFKDemoted'|'hasHit'): boolean?
---@overload fun(name: 'HasGunlicense'|'Arrested'|'wanted'|'AFK'|'AFKDemoted'|'hasHit', fallback: boolean): boolean
---@overload fun<T>(name: 'HasGunlicense'|'Arrested'|'wanted'|'AFK'|'AFKDemoted'|'hasHit', fallback: T): boolean|T
---@overload fun(name: 'hitTarget'): Player?
---@overload fun(name: 'hitTarget', fallback: Player): Player
---@overload fun<T>(name: 'hitTarget', fallback: T): Player|T
---@param name string
---@param fallback? any
---@return any
function Player:getDarkRPVar(name, fallback) end

---@param name string
---@param target? Player|Player[]
function Player:removeDarkRPVar(name, target) end

---@param name string
---@param value any
---@param target? Player|Player[]
function Player:setDarkRPVar(name, value, target) end

---@param name string
---@param value any
function Player:setSelfDarkRPVar(name, value) end

function Player:setDarkRPVarsAttribute() end

function Player:sendDarkRPVars() end

---@param name string
---@param firstRun? boolean
---@return string?
function Player:setRPName(name, firstRun) end

---@return string
function Player:SteamName() end

---@return boolean
function Player:isInRoom() end

---@return DarkRP.Job
function Player:getJobTable() end

---@return DarkRP.Agenda?
function Player:getAgendaTable() end

---@return DarkRP.Agenda?
function Player:getAgenda() end

---@param searchDistance? number
---@param hitDistance? number
---@param filter? fun(ent:Entity):boolean
---@return ...([Entity,number]|[nil,nil])
function Player:getEyeSightHitEntity(searchDistance, hitDistance, filter) end

---@param privilege string
---@return boolean
function Player:hasDarkRPPrivilege(privilege) end

function Player:restorePlayerData() end

---@param item DarkRP.CustomEntity
function Player:addCustomEntity(item) end

---@param item DarkRP.CustomEntity
function Player:removeCustomEntity(item) end

---@param item DarkRP.CustomEntity
---@return boolean
function Player:customEntityLimitReached(item) end

---@param item DarkRP.CustomEntity
---@return number
function Player:customEntityCount(item) end

---@param team number
---@return string?
function Player:getPreferredModel(team) end

---@param applyHealth? boolean
function Player:applyPlayerClassVars(applyHealth) end

---@param ent Entity
---@return boolean
function Player:canKeysLock(ent) end

---@param ent Entity
---@return boolean
function Player:canKeysUnlock(ent) end

function Player:keysUnOwnAll() end

function Player:doPropertyTax() end

function Player:initiateTax() end

function Player:sendDoorData() end

function Player:drawHitInfo() end

function Player:stopHitInfo() end

function Player:drawPlayerInfo() end

function Player:drawWantedInfo() end

---@return boolean?
function Player:isHitman() end

---@return boolean
function Player:hasHit() end

---@return Player?
function Player:getHitTarget() end

---@return number
function Player:getHitPrice() end

---@param customer Player
---@param target Player
---@param price number
---@return boolean
function Player:requestHit(customer, target, price) end

---@param customer Player
---@param target Player
---@param price number
function Player:placeHit(customer, target, price) end

---@param target Player?
function Player:setHitTarget(target) end

---@param price number?
function Player:setHitPrice(price) end

---@param customer Player?
function Player:setHitCustomer(customer) end

---@return Player?
function Player:getHitCustomer() end

---@param message string
function Player:abortHit(message) end

function Player:cancelHit() end

function Player:finishHit() end

function Player:newHungerData() end

function Player:hungerUpdate() end

---@return boolean?
function Player:isCook() end

---@return boolean?
function Player:isMedic() end

---@return boolean?
function Player:isMayor() end

---@return boolean?
function Player:isChief() end

---@param team number
---@param force? boolean
---@param suppressNotification? boolean
---@param ignoreMaxMembers? boolean
---@return boolean
function Player:changeTeam(team, force, suppressNotification, ignoreMaxMembers) end

---@param job string
function Player:updateJob(job) end

---@param team number
function Player:teamUnBan(team) end

---@param team number
---@param duration? number
function Player:teamBan(team, duration) end

---@param team? number
---@return number?
function Player:teamBanTimeLeft(team) end

---@param team number
---@return boolean,number?
function Player:changeAllowed(team) end

---@param amount number
---@return boolean
function Player:canAfford(amount) end

---@param amount number
---@return false?
function Player:addMoney(amount) end

function Player:payDay() end

---@return boolean?
function Player:isArrested() end

---@return boolean?
function Player:isWanted() end

---@return string?
function Player:getWantedReason() end

---@return boolean?
function Player:isCP() end

---@param warranter Player
---@param reason string
function Player:warrant(warranter, reason) end

---@param unwarranter? Player
function Player:unWarrant(unwarranter) end

---@param suspect Player
---@param actor Player
---@param reason string
function Player:requestWarrant(suspect, actor, reason) end

---@param actor Player
---@param reason string
---@param duration? number
function Player:wanted(actor, reason, duration) end

---@param actor? Player
function Player:unWanted(actor) end

---@param duration? number
---@param arrester? Player
function Player:arrest(duration, arrester) end

---@param unarrester? Player
---@param teleportOverride? Vector|boolean
function Player:unArrest(unarrester, teleportOverride) end


---@class Vector
local Vector = {}

---@param filter? Entity|Entity[]|function
---@param ply? Player
---@return boolean,Vector
function Vector:isInSight(filter, ply) end
