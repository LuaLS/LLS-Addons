---@meta

-- Generated from local hook signatures (SHA-256 b735dd136eb0e753acee938fe4495de7649378e32f63ff5601b70ef941b28d42).

---@class GM
local GM = {}

---@param ply Player
---@param name string
---@return boolean?
---@return string?
function GM:CanChangeRPName(ply, name) end

function GM:DarkRPDBInitialized() end

function GM:DarkRPFinishedLoading() end

---@param message string
---@param color Color
function GM:DarkRPLogPrinted(message, color) end

function GM:DarkRPPreLoadModules() end

function GM:DarkRPStartedLoading() end

---@param ply Player
---@param name string
---@param old any
---@param new any
function GM:DarkRPVarChanged(ply, name, old, new) end

function GM:DatabaseInitialized() end

---@param ply Player
---@return boolean?
function GM:DrawChatIndicator(ply) end

function GM:F4MenuTabs() end

---@param ply Player
---@param target Player
---@return boolean?
function GM:FSpectate_canSpectate(ply, target) end

---@param ply Player
---@param target Player
function GM:FSpectate_start(ply, target) end

---@param ply Player
function GM:FSpectate_stop(ply) end

---@param ply Player
---@param pos Vector
function GM:FTPToPos(ply, pos) end

---@param door Entity
---@return boolean?
function GM:HUDDrawDoorData(door) end

---@param ply Player
---@param text string
---@param teamOnly boolean
---@param dead boolean
function GM:PostPlayerSay(ply, text, teamOnly, dead) end

---@param ply Player
function GM:UpdatePlayerSpeed(ply) end

---@param ply Player?
---@param agenda DarkRP.Agenda
---@param text string
---@return string?
function GM:agendaUpdated(ply, agenda, text) end

---@param ply Player
---@param npc NPC
---@return number?
function GM:calculateNPCKillPay(ply, npc) end

---@param officer Player
---@param suspect Player
---@return boolean?
---@return string?
function GM:canArrest(officer, suspect) end

---@param ply Player
---@param item DarkRP.Ammo
---@return boolean?
---@return boolean?
---@return string?
---@return number?
function GM:canBuyAmmo(ply, item) end

---@param ply Player
---@param item DarkRP.CustomEntity
---@return boolean?
---@return boolean?
---@return string?
---@return number?
function GM:canBuyCustomEntity(ply, item) end

---@param ply Player
---@param item DarkRP.Shipment
---@return boolean?
---@return boolean?
---@return string?
---@return number?
function GM:canBuyPistol(ply, item) end

---@param ply Player
---@param item DarkRP.Shipment
---@return boolean?
---@return boolean?
---@return string?
---@return number?
function GM:canBuyShipment(ply, item) end

---@param ply Player
---@param item DarkRP.Vehicle
---@return boolean?
---@return boolean?
---@return string?
---@return number?
function GM:canBuyVehicle(ply, item) end

---@param ply Player
---@param title string
---@return boolean?
---@return string?
function GM:canChangeJob(ply, title) end

---@param ply Player
---@param command string
---@param args? string
---@return boolean?
function GM:canChatCommand(ply, command, args) end

---@param ply Player
---@param match string
---@param text string
---@return boolean?
function GM:canChatSound(ply, match, text) end

---@param ply Player
---@param target Player
---@param reason string
---@return boolean?
---@return string?
function GM:canDemote(ply, target, reason) end

---@param ply Player
---@param weapon Weapon
---@return boolean?
function GM:canDropWeapon(ply, weapon) end

---@param ply Player
---@param npc NPC
---@return boolean?
function GM:canEarnNPCKillPay(ply, npc) end

---@param ply Player
---@param target Player
---@return boolean?
---@return string?
function GM:canGiveLicense(ply, target) end

---@param ply Player
---@param afk boolean
---@return boolean?
---@return string?
function GM:canGoAFK(ply, afk) end

---@param ply Player
---@param ent Entity
---@return boolean?
function GM:canKeysLock(ply, ent) end

---@param ply Player
---@param ent Entity
---@return boolean?
function GM:canKeysUnlock(ply, ent) end

---@param ply Player
---@param tax number
---@return boolean?
---@return number?
function GM:canPropertyTax(ply, tax) end

---@param target Player
---@param ply Player
---@param reason string
---@return boolean?
---@return string?
function GM:canRemoveWarrant(target, ply, reason) end

---@param hitman Player
---@param customer Player
---@param target Player
---@param price number
---@return boolean?
---@return string?
function GM:canRequestHit(hitman, customer, target, price) end

---@param target Player
---@param ply Player
---@param reason string
---@return boolean?
---@return string?
function GM:canRequestWarrant(target, ply, reason) end

---@param ply Player
---@param text string
---@param color Color
---@return boolean?
function GM:canSeeLogMessage(ply, text, color) end

---@param ply Player
---@param force boolean
---@return boolean?
function GM:canSleep(ply, force) end

---@param vote DarkRP.Vote
---@return boolean?
---@return string?
function GM:canStartVote(vote) end

---@param ply Player
---@return boolean?
function GM:canTax(ply) end

---@param ply Player
---@param ent Entity
---@return boolean?
function GM:canTaxEntity(ply, ent) end

---@param target Player
---@param actor Player
---@return boolean?
---@return string?
function GM:canUnwant(target, actor) end

---@param ply Player
---@param vote DarkRP.Vote
---@return boolean?
function GM:canVote(ply, vote) end

---@param target Player
---@param actor Player
---@param reason string
---@return boolean?
---@return string?
function GM:canWanted(target, actor, reason) end

---@param ply Player
---@return boolean?
function GM:chatHideRecipient(ply) end

---@param ply Player
---@return number?
function GM:demoteTeam(ply) end

---@param ply Player
---@param door Entity
---@return number?
function GM:getDoorCost(ply, door) end

---@param ply Player
---@param vehicle Vehicle
---@return number?
function GM:getVehicleCost(ply, vehicle) end

---@param vote DarkRP.Vote
---@param yes number
---@param no number
---@return number?
function GM:getVoteResults(vote, yes, no) end

---@param ply Player
---@param ent Entity
---@return boolean?
function GM:hideSellDoorMessage(ply, ent) end

---@param ply Player
---@param energy number
---@return number?
function GM:hungerUpdate(ply, energy) end

function GM:loadCustomDarkRPItems() end

---@param ply Player
function GM:lockdownEnded(ply) end

---@param ply Player
function GM:lockdownStarted(ply) end

---@param players Player[]
function GM:lotteryEnded(players) end

---@param ply Player
---@param amount number
function GM:lotteryStarted(ply, amount) end

---@param title string
---@param agenda DarkRP.Agenda
function GM:onAgendaRemoved(title, agenda) end

---@param ply Player
---@param door Entity
---@param target Player
function GM:onAllowedToOwnAdded(ply, door, target) end

---@param ply Player
---@param door Entity
---@param target Player
function GM:onAllowedToOwnRemoved(ply, door, target) end

---@param id number
---@param item DarkRP.Ammo
function GM:onAmmoTypeRemoved(id, item) end

---@param ply Player
---@param command string
---@param args string
---@param results table
---@return string?
---@return function?
function GM:onChatCommand(ply, command, args, results) end

---@param ply Player
---@param match string
---@param text string
function GM:onChatSound(ply, match, text) end

---@param name string
---@param group DarkRP.DemoteGroup
function GM:onDemoteGroupRemoved(name, group) end

---@param name string
---@param teams table
function GM:onEntityGroupRemoved(name, teams) end

---@param id number
---@param item DarkRP.CustomEntity
function GM:onEntityRemoved(id, item) end

---@param id number
---@param food DarkRP.Food
function GM:onFoodItemRemoved(id, food) end

---@param id number
---@param check function
function GM:onGroupChatRemoved(id, check) end

---@param hitman Player
---@param target Player
---@param customer Player
function GM:onHitAccepted(hitman, target, customer) end

---@param hitman Player
---@param target Player
---@param customer Player
function GM:onHitCompleted(hitman, target, customer) end

---@param hitman Player
---@param target Player
---@param message string
function GM:onHitFailed(hitman, target, message) end

---@param id number
---@param job DarkRP.Job
function GM:onJobRemoved(id, job) end

---@param door Entity
function GM:onKeysLocked(door) end

---@param door Entity
function GM:onKeysUnlocked(door) end

---@param recipient Player|Player[]
---@param messageType number
---@param duration number
---@param message string
---@return boolean?
function GM:onNotify(recipient, messageType, duration, message) end

---@param ply Player
---@param tax number
---@param money number
function GM:onPaidTax(ply, tax, money) end

---@param ply Player
---@param old string
---@param new string
function GM:onPlayerChangedName(ply, old, new) end

---@param source Player
---@param target Player
---@param reason string
function GM:onPlayerDemoted(source, target, reason) end

---@param ply Player
---@param data DarkRP.PlayerData
---@return DarkRP.PlayerData?
function GM:onPlayerFirstJoined(ply, data) end

---@param ply Player
---@param tax number
---@param affordable boolean
function GM:onPropertyTax(ply, tax, affordable) end

---@param id number
---@param item DarkRP.Shipment
function GM:onShipmentRemoved(id, item) end

---@param error any
function GM:onSimplerrError(error) end

---@param id number
---@param item DarkRP.Vehicle
function GM:onVehicleRemoved(id, item) end

---@param vote DarkRP.Vote
function GM:onVoteStarted(vote) end

---@param ply Player
function GM:playerAFKDemoted(ply) end

---@param ply Player
---@param duration number
---@param officer? Player
function GM:playerArrested(ply, duration, officer) end

---@param ply Player
---@param item DarkRP.Ammo
---@param ammo Entity
---@param cost number
function GM:playerBoughtAmmo(ply, item, ammo, cost) end

---@param ply Player
---@param item DarkRP.CustomEntity
---@param ent Entity
---@param cost number
function GM:playerBoughtCustomEntity(ply, item, ent, cost) end

---@param ply Player
---@param item DarkRP.Vehicle
---@param vehicle Vehicle
---@param cost number
function GM:playerBoughtCustomVehicle(ply, item, vehicle, cost) end

---@param ply Player
---@param ent Entity
---@param cost number
function GM:playerBoughtDoor(ply, ent, cost) end

---@param ply Player
---@param item DarkRP.Food
---@param food Entity
---@param cost number
function GM:playerBoughtFood(ply, item, food, cost) end

---@param ply Player
---@param item DarkRP.Shipment
---@param weapon Weapon
---@param cost number
function GM:playerBoughtPistol(ply, item, weapon, cost) end

---@param ply Player
---@param item DarkRP.Shipment
---@param crate Entity
---@param cost number
function GM:playerBoughtShipment(ply, item, crate, cost) end

---@param ply Player
---@param ent Vehicle
---@param cost number
function GM:playerBoughtVehicle(ply, ent, cost) end

---@param ply Player
---@param door Entity
---@return boolean?
---@return string?
---@return boolean?
function GM:playerBuyDoor(ply, door) end

---@param ply Player
---@param vehicle Vehicle
---@return boolean?
---@return string?
---@return boolean?
function GM:playerBuyVehicle(ply, vehicle) end

---@param ply Player
---@param team number
---@param force boolean
---@return boolean?
---@return string?
function GM:playerCanChangeTeam(ply, team, force) end

---@param ply Player
function GM:playerClassVarsApplied(ply) end

---@param ply Player
---@param recipient Player
---@param amount number
---@param cheque Entity
function GM:playerDroppedCheque(ply, recipient, amount, cheque) end

---@param ply Player
---@param amount number
---@param bag Entity
function GM:playerDroppedMoney(ply, amount, bag) end

---@param ply Player
function GM:playerEnteredLottery(ply) end

---@param ply Player
---@param recipient Player
---@param amount number
function GM:playerGaveMoney(ply, recipient, amount) end

---@param ply Player
---@param amount number
---@return boolean?
---@return string?
---@return number?
function GM:playerGetSalary(ply, amount) end

---@param ply Player
---@param issuer Player
function GM:playerGotLicense(ply, issuer) end

---@param ply Player
---@param ent Entity
---@param refund number
function GM:playerKeysSold(ply, ent, refund) end

---@param ply Player
---@param door Entity
---@return boolean?
---@return string?
function GM:playerSellDoor(ply, door) end

---@param ply Player
---@param vehicle Vehicle
---@return boolean?
---@return string?
function GM:playerSellVehicle(ply, vehicle) end

---@param ply Player
---@param afk boolean
function GM:playerSetAFK(ply, afk) end

---@param ply Player
function GM:playerStarved(ply) end

---@param ply Player
---@param officer? Player
---@param teleport? Vector|boolean
function GM:playerUnArrested(ply, officer, teleport) end

---@param ply Player
---@param actor? Player
function GM:playerUnWanted(ply, actor) end

---@param ply Player
---@param actor? Player
function GM:playerUnWarranted(ply, actor) end

---@param ply Player
---@param amount number
---@param previous number
---@return number?
function GM:playerWalletChanged(ply, amount, previous) end

---@param ply Player
---@param actor Player
---@param reason string
function GM:playerWanted(ply, actor, reason) end

---@param ply Player
---@param actor Player
---@param reason string
function GM:playerWarranted(ply, actor, reason) end

---@param gamemode? GM
function GM:postLoadCustomDarkRPItems(gamemode) end

---@param before number
---@param after number
function GM:teamChanged(before, after) end

hook = {}

---@overload fun(eventName: 'CanChangeRPName', identifier: string, callback: fun(ply: Player, name: string))
---@overload fun(eventName: 'CanChangeRPName', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, name: string))
---@overload fun(eventName: 'DarkRPDBInitialized', identifier: string, callback: fun())
---@overload fun(eventName: 'DarkRPDBInitialized', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'DarkRPFinishedLoading', identifier: string, callback: fun())
---@overload fun(eventName: 'DarkRPFinishedLoading', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'DarkRPLogPrinted', identifier: string, callback: fun(message: string, color: Color))
---@overload fun(eventName: 'DarkRPLogPrinted', identifier: Entity|Panel|table, callback: fun(self: any, message: string, color: Color))
---@overload fun(eventName: 'DarkRPPreLoadModules', identifier: string, callback: fun())
---@overload fun(eventName: 'DarkRPPreLoadModules', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'DarkRPStartedLoading', identifier: string, callback: fun())
---@overload fun(eventName: 'DarkRPStartedLoading', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'DarkRPVarChanged', identifier: string, callback: fun(ply: Player, name: string, old: any, new: any))
---@overload fun(eventName: 'DarkRPVarChanged', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, name: string, old: any, new: any))
---@overload fun(eventName: 'DatabaseInitialized', identifier: string, callback: fun())
---@overload fun(eventName: 'DatabaseInitialized', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'DrawChatIndicator', identifier: string, callback: fun(ply: Player))
---@overload fun(eventName: 'DrawChatIndicator', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player))
---@overload fun(eventName: 'F4MenuTabs', identifier: string, callback: fun())
---@overload fun(eventName: 'F4MenuTabs', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'FSpectate_canSpectate', identifier: string, callback: fun(ply: Player, target: Player))
---@overload fun(eventName: 'FSpectate_canSpectate', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, target: Player))
---@overload fun(eventName: 'FSpectate_start', identifier: string, callback: fun(ply: Player, target: Player))
---@overload fun(eventName: 'FSpectate_start', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, target: Player))
---@overload fun(eventName: 'FSpectate_stop', identifier: string, callback: fun(ply: Player))
---@overload fun(eventName: 'FSpectate_stop', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player))
---@overload fun(eventName: 'FTPToPos', identifier: string, callback: fun(ply: Player, pos: Vector))
---@overload fun(eventName: 'FTPToPos', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, pos: Vector))
---@overload fun(eventName: 'HUDDrawDoorData', identifier: string, callback: fun(door: Entity))
---@overload fun(eventName: 'HUDDrawDoorData', identifier: Entity|Panel|table, callback: fun(self: any, door: Entity))
---@overload fun(eventName: 'PostPlayerSay', identifier: string, callback: fun(ply: Player, text: string, teamOnly: boolean, dead: boolean))
---@overload fun(eventName: 'PostPlayerSay', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, text: string, teamOnly: boolean, dead: boolean))
---@overload fun(eventName: 'UpdatePlayerSpeed', identifier: string, callback: fun(ply: Player))
---@overload fun(eventName: 'UpdatePlayerSpeed', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player))
---@overload fun(eventName: 'agendaUpdated', identifier: string, callback: fun(ply: Player?, agenda: DarkRP.Agenda, text: string))
---@overload fun(eventName: 'agendaUpdated', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player?, agenda: DarkRP.Agenda, text: string))
---@overload fun(eventName: 'calculateNPCKillPay', identifier: string, callback: fun(ply: Player, npc: NPC))
---@overload fun(eventName: 'calculateNPCKillPay', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, npc: NPC))
---@overload fun(eventName: 'canArrest', identifier: string, callback: fun(officer: Player, suspect: Player))
---@overload fun(eventName: 'canArrest', identifier: Entity|Panel|table, callback: fun(self: any, officer: Player, suspect: Player))
---@overload fun(eventName: 'canBuyAmmo', identifier: string, callback: fun(ply: Player, item: DarkRP.Ammo))
---@overload fun(eventName: 'canBuyAmmo', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, item: DarkRP.Ammo))
---@overload fun(eventName: 'canBuyCustomEntity', identifier: string, callback: fun(ply: Player, item: DarkRP.CustomEntity))
---@overload fun(eventName: 'canBuyCustomEntity', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, item: DarkRP.CustomEntity))
---@overload fun(eventName: 'canBuyPistol', identifier: string, callback: fun(ply: Player, item: DarkRP.Shipment))
---@overload fun(eventName: 'canBuyPistol', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, item: DarkRP.Shipment))
---@overload fun(eventName: 'canBuyShipment', identifier: string, callback: fun(ply: Player, item: DarkRP.Shipment))
---@overload fun(eventName: 'canBuyShipment', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, item: DarkRP.Shipment))
---@overload fun(eventName: 'canBuyVehicle', identifier: string, callback: fun(ply: Player, item: DarkRP.Vehicle))
---@overload fun(eventName: 'canBuyVehicle', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, item: DarkRP.Vehicle))
---@overload fun(eventName: 'canChangeJob', identifier: string, callback: fun(ply: Player, title: string))
---@overload fun(eventName: 'canChangeJob', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, title: string))
---@overload fun(eventName: 'canChatCommand', identifier: string, callback: fun(ply: Player, command: string, args?: string))
---@overload fun(eventName: 'canChatCommand', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, command: string, args?: string))
---@overload fun(eventName: 'canChatSound', identifier: string, callback: fun(ply: Player, match: string, text: string))
---@overload fun(eventName: 'canChatSound', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, match: string, text: string))
---@overload fun(eventName: 'canDemote', identifier: string, callback: fun(ply: Player, target: Player, reason: string))
---@overload fun(eventName: 'canDemote', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, target: Player, reason: string))
---@overload fun(eventName: 'canDropWeapon', identifier: string, callback: fun(ply: Player, weapon: Weapon))
---@overload fun(eventName: 'canDropWeapon', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, weapon: Weapon))
---@overload fun(eventName: 'canEarnNPCKillPay', identifier: string, callback: fun(ply: Player, npc: NPC))
---@overload fun(eventName: 'canEarnNPCKillPay', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, npc: NPC))
---@overload fun(eventName: 'canGiveLicense', identifier: string, callback: fun(ply: Player, target: Player))
---@overload fun(eventName: 'canGiveLicense', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, target: Player))
---@overload fun(eventName: 'canGoAFK', identifier: string, callback: fun(ply: Player, afk: boolean))
---@overload fun(eventName: 'canGoAFK', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, afk: boolean))
---@overload fun(eventName: 'canKeysLock', identifier: string, callback: fun(ply: Player, ent: Entity))
---@overload fun(eventName: 'canKeysLock', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, ent: Entity))
---@overload fun(eventName: 'canKeysUnlock', identifier: string, callback: fun(ply: Player, ent: Entity))
---@overload fun(eventName: 'canKeysUnlock', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, ent: Entity))
---@overload fun(eventName: 'canPropertyTax', identifier: string, callback: fun(ply: Player, tax: number))
---@overload fun(eventName: 'canPropertyTax', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, tax: number))
---@overload fun(eventName: 'canRemoveWarrant', identifier: string, callback: fun(target: Player, ply: Player, reason: string))
---@overload fun(eventName: 'canRemoveWarrant', identifier: Entity|Panel|table, callback: fun(self: any, target: Player, ply: Player, reason: string))
---@overload fun(eventName: 'canRequestHit', identifier: string, callback: fun(hitman: Player, customer: Player, target: Player, price: number))
---@overload fun(eventName: 'canRequestHit', identifier: Entity|Panel|table, callback: fun(self: any, hitman: Player, customer: Player, target: Player, price: number))
---@overload fun(eventName: 'canRequestWarrant', identifier: string, callback: fun(target: Player, ply: Player, reason: string))
---@overload fun(eventName: 'canRequestWarrant', identifier: Entity|Panel|table, callback: fun(self: any, target: Player, ply: Player, reason: string))
---@overload fun(eventName: 'canSeeLogMessage', identifier: string, callback: fun(ply: Player, text: string, color: Color))
---@overload fun(eventName: 'canSeeLogMessage', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, text: string, color: Color))
---@overload fun(eventName: 'canSleep', identifier: string, callback: fun(ply: Player, force: boolean))
---@overload fun(eventName: 'canSleep', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, force: boolean))
---@overload fun(eventName: 'canStartVote', identifier: string, callback: fun(vote: DarkRP.Vote))
---@overload fun(eventName: 'canStartVote', identifier: Entity|Panel|table, callback: fun(self: any, vote: DarkRP.Vote))
---@overload fun(eventName: 'canTax', identifier: string, callback: fun(ply: Player))
---@overload fun(eventName: 'canTax', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player))
---@overload fun(eventName: 'canTaxEntity', identifier: string, callback: fun(ply: Player, ent: Entity))
---@overload fun(eventName: 'canTaxEntity', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, ent: Entity))
---@overload fun(eventName: 'canUnwant', identifier: string, callback: fun(target: Player, actor: Player))
---@overload fun(eventName: 'canUnwant', identifier: Entity|Panel|table, callback: fun(self: any, target: Player, actor: Player))
---@overload fun(eventName: 'canVote', identifier: string, callback: fun(ply: Player, vote: DarkRP.Vote))
---@overload fun(eventName: 'canVote', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, vote: DarkRP.Vote))
---@overload fun(eventName: 'canWanted', identifier: string, callback: fun(target: Player, actor: Player, reason: string))
---@overload fun(eventName: 'canWanted', identifier: Entity|Panel|table, callback: fun(self: any, target: Player, actor: Player, reason: string))
---@overload fun(eventName: 'chatHideRecipient', identifier: string, callback: fun(ply: Player))
---@overload fun(eventName: 'chatHideRecipient', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player))
---@overload fun(eventName: 'demoteTeam', identifier: string, callback: fun(ply: Player))
---@overload fun(eventName: 'demoteTeam', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player))
---@overload fun(eventName: 'getDoorCost', identifier: string, callback: fun(ply: Player, door: Entity))
---@overload fun(eventName: 'getDoorCost', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, door: Entity))
---@overload fun(eventName: 'getVehicleCost', identifier: string, callback: fun(ply: Player, vehicle: Vehicle))
---@overload fun(eventName: 'getVehicleCost', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, vehicle: Vehicle))
---@overload fun(eventName: 'getVoteResults', identifier: string, callback: fun(vote: DarkRP.Vote, yes: number, no: number))
---@overload fun(eventName: 'getVoteResults', identifier: Entity|Panel|table, callback: fun(self: any, vote: DarkRP.Vote, yes: number, no: number))
---@overload fun(eventName: 'hideSellDoorMessage', identifier: string, callback: fun(ply: Player, ent: Entity))
---@overload fun(eventName: 'hideSellDoorMessage', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, ent: Entity))
---@overload fun(eventName: 'hungerUpdate', identifier: string, callback: fun(ply: Player, energy: number))
---@overload fun(eventName: 'hungerUpdate', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, energy: number))
---@overload fun(eventName: 'loadCustomDarkRPItems', identifier: string, callback: fun())
---@overload fun(eventName: 'loadCustomDarkRPItems', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'lockdownEnded', identifier: string, callback: fun(ply: Player))
---@overload fun(eventName: 'lockdownEnded', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player))
---@overload fun(eventName: 'lockdownStarted', identifier: string, callback: fun(ply: Player))
---@overload fun(eventName: 'lockdownStarted', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player))
---@overload fun(eventName: 'lotteryEnded', identifier: string, callback: fun(players: Player[]))
---@overload fun(eventName: 'lotteryEnded', identifier: Entity|Panel|table, callback: fun(self: any, players: Player[]))
---@overload fun(eventName: 'lotteryStarted', identifier: string, callback: fun(ply: Player, amount: number))
---@overload fun(eventName: 'lotteryStarted', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, amount: number))
---@overload fun(eventName: 'onAgendaRemoved', identifier: string, callback: fun(title: string, agenda: DarkRP.Agenda))
---@overload fun(eventName: 'onAgendaRemoved', identifier: Entity|Panel|table, callback: fun(self: any, title: string, agenda: DarkRP.Agenda))
---@overload fun(eventName: 'onAllowedToOwnAdded', identifier: string, callback: fun(ply: Player, door: Entity, target: Player))
---@overload fun(eventName: 'onAllowedToOwnAdded', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, door: Entity, target: Player))
---@overload fun(eventName: 'onAllowedToOwnRemoved', identifier: string, callback: fun(ply: Player, door: Entity, target: Player))
---@overload fun(eventName: 'onAllowedToOwnRemoved', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, door: Entity, target: Player))
---@overload fun(eventName: 'onAmmoTypeRemoved', identifier: string, callback: fun(id: number, item: DarkRP.Ammo))
---@overload fun(eventName: 'onAmmoTypeRemoved', identifier: Entity|Panel|table, callback: fun(self: any, id: number, item: DarkRP.Ammo))
---@overload fun(eventName: 'onChatCommand', identifier: string, callback: fun(ply: Player, command: string, args: string, results: table))
---@overload fun(eventName: 'onChatCommand', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, command: string, args: string, results: table))
---@overload fun(eventName: 'onChatSound', identifier: string, callback: fun(ply: Player, match: string, text: string))
---@overload fun(eventName: 'onChatSound', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, match: string, text: string))
---@overload fun(eventName: 'onDemoteGroupRemoved', identifier: string, callback: fun(name: string, group: DarkRP.DemoteGroup))
---@overload fun(eventName: 'onDemoteGroupRemoved', identifier: Entity|Panel|table, callback: fun(self: any, name: string, group: DarkRP.DemoteGroup))
---@overload fun(eventName: 'onEntityGroupRemoved', identifier: string, callback: fun(name: string, teams: table))
---@overload fun(eventName: 'onEntityGroupRemoved', identifier: Entity|Panel|table, callback: fun(self: any, name: string, teams: table))
---@overload fun(eventName: 'onEntityRemoved', identifier: string, callback: fun(id: number, item: DarkRP.CustomEntity))
---@overload fun(eventName: 'onEntityRemoved', identifier: Entity|Panel|table, callback: fun(self: any, id: number, item: DarkRP.CustomEntity))
---@overload fun(eventName: 'onFoodItemRemoved', identifier: string, callback: fun(id: number, food: DarkRP.Food))
---@overload fun(eventName: 'onFoodItemRemoved', identifier: Entity|Panel|table, callback: fun(self: any, id: number, food: DarkRP.Food))
---@overload fun(eventName: 'onGroupChatRemoved', identifier: string, callback: fun(id: number, check: function))
---@overload fun(eventName: 'onGroupChatRemoved', identifier: Entity|Panel|table, callback: fun(self: any, id: number, check: function))
---@overload fun(eventName: 'onHitAccepted', identifier: string, callback: fun(hitman: Player, target: Player, customer: Player))
---@overload fun(eventName: 'onHitAccepted', identifier: Entity|Panel|table, callback: fun(self: any, hitman: Player, target: Player, customer: Player))
---@overload fun(eventName: 'onHitCompleted', identifier: string, callback: fun(hitman: Player, target: Player, customer: Player))
---@overload fun(eventName: 'onHitCompleted', identifier: Entity|Panel|table, callback: fun(self: any, hitman: Player, target: Player, customer: Player))
---@overload fun(eventName: 'onHitFailed', identifier: string, callback: fun(hitman: Player, target: Player, message: string))
---@overload fun(eventName: 'onHitFailed', identifier: Entity|Panel|table, callback: fun(self: any, hitman: Player, target: Player, message: string))
---@overload fun(eventName: 'onJobRemoved', identifier: string, callback: fun(id: number, job: DarkRP.Job))
---@overload fun(eventName: 'onJobRemoved', identifier: Entity|Panel|table, callback: fun(self: any, id: number, job: DarkRP.Job))
---@overload fun(eventName: 'onKeysLocked', identifier: string, callback: fun(door: Entity))
---@overload fun(eventName: 'onKeysLocked', identifier: Entity|Panel|table, callback: fun(self: any, door: Entity))
---@overload fun(eventName: 'onKeysUnlocked', identifier: string, callback: fun(door: Entity))
---@overload fun(eventName: 'onKeysUnlocked', identifier: Entity|Panel|table, callback: fun(self: any, door: Entity))
---@overload fun(eventName: 'onNotify', identifier: string, callback: fun(recipient: Player|Player[], messageType: number, duration: number, message: string))
---@overload fun(eventName: 'onNotify', identifier: Entity|Panel|table, callback: fun(self: any, recipient: Player|Player[], messageType: number, duration: number, message: string))
---@overload fun(eventName: 'onPaidTax', identifier: string, callback: fun(ply: Player, tax: number, money: number))
---@overload fun(eventName: 'onPaidTax', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, tax: number, money: number))
---@overload fun(eventName: 'onPlayerChangedName', identifier: string, callback: fun(ply: Player, old: string, new: string))
---@overload fun(eventName: 'onPlayerChangedName', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, old: string, new: string))
---@overload fun(eventName: 'onPlayerDemoted', identifier: string, callback: fun(source: Player, target: Player, reason: string))
---@overload fun(eventName: 'onPlayerDemoted', identifier: Entity|Panel|table, callback: fun(self: any, source: Player, target: Player, reason: string))
---@overload fun(eventName: 'onPlayerFirstJoined', identifier: string, callback: fun(ply: Player, data: DarkRP.PlayerData))
---@overload fun(eventName: 'onPlayerFirstJoined', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, data: DarkRP.PlayerData))
---@overload fun(eventName: 'onPropertyTax', identifier: string, callback: fun(ply: Player, tax: number, affordable: boolean))
---@overload fun(eventName: 'onPropertyTax', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, tax: number, affordable: boolean))
---@overload fun(eventName: 'onShipmentRemoved', identifier: string, callback: fun(id: number, item: DarkRP.Shipment))
---@overload fun(eventName: 'onShipmentRemoved', identifier: Entity|Panel|table, callback: fun(self: any, id: number, item: DarkRP.Shipment))
---@overload fun(eventName: 'onSimplerrError', identifier: string, callback: fun(error: any))
---@overload fun(eventName: 'onSimplerrError', identifier: Entity|Panel|table, callback: fun(self: any, error: any))
---@overload fun(eventName: 'onVehicleRemoved', identifier: string, callback: fun(id: number, item: DarkRP.Vehicle))
---@overload fun(eventName: 'onVehicleRemoved', identifier: Entity|Panel|table, callback: fun(self: any, id: number, item: DarkRP.Vehicle))
---@overload fun(eventName: 'onVoteStarted', identifier: string, callback: fun(vote: DarkRP.Vote))
---@overload fun(eventName: 'onVoteStarted', identifier: Entity|Panel|table, callback: fun(self: any, vote: DarkRP.Vote))
---@overload fun(eventName: 'playerAFKDemoted', identifier: string, callback: fun(ply: Player))
---@overload fun(eventName: 'playerAFKDemoted', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player))
---@overload fun(eventName: 'playerArrested', identifier: string, callback: fun(ply: Player, duration: number, officer?: Player))
---@overload fun(eventName: 'playerArrested', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, duration: number, officer?: Player))
---@overload fun(eventName: 'playerBoughtAmmo', identifier: string, callback: fun(ply: Player, item: DarkRP.Ammo, ammo: Entity, cost: number))
---@overload fun(eventName: 'playerBoughtAmmo', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, item: DarkRP.Ammo, ammo: Entity, cost: number))
---@overload fun(eventName: 'playerBoughtCustomEntity', identifier: string, callback: fun(ply: Player, item: DarkRP.CustomEntity, ent: Entity, cost: number))
---@overload fun(eventName: 'playerBoughtCustomEntity', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, item: DarkRP.CustomEntity, ent: Entity, cost: number))
---@overload fun(eventName: 'playerBoughtCustomVehicle', identifier: string, callback: fun(ply: Player, item: DarkRP.Vehicle, vehicle: Vehicle, cost: number))
---@overload fun(eventName: 'playerBoughtCustomVehicle', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, item: DarkRP.Vehicle, vehicle: Vehicle, cost: number))
---@overload fun(eventName: 'playerBoughtDoor', identifier: string, callback: fun(ply: Player, ent: Entity, cost: number))
---@overload fun(eventName: 'playerBoughtDoor', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, ent: Entity, cost: number))
---@overload fun(eventName: 'playerBoughtFood', identifier: string, callback: fun(ply: Player, item: DarkRP.Food, food: Entity, cost: number))
---@overload fun(eventName: 'playerBoughtFood', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, item: DarkRP.Food, food: Entity, cost: number))
---@overload fun(eventName: 'playerBoughtPistol', identifier: string, callback: fun(ply: Player, item: DarkRP.Shipment, weapon: Weapon, cost: number))
---@overload fun(eventName: 'playerBoughtPistol', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, item: DarkRP.Shipment, weapon: Weapon, cost: number))
---@overload fun(eventName: 'playerBoughtShipment', identifier: string, callback: fun(ply: Player, item: DarkRP.Shipment, crate: Entity, cost: number))
---@overload fun(eventName: 'playerBoughtShipment', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, item: DarkRP.Shipment, crate: Entity, cost: number))
---@overload fun(eventName: 'playerBoughtVehicle', identifier: string, callback: fun(ply: Player, ent: Vehicle, cost: number))
---@overload fun(eventName: 'playerBoughtVehicle', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, ent: Vehicle, cost: number))
---@overload fun(eventName: 'playerBuyDoor', identifier: string, callback: fun(ply: Player, door: Entity))
---@overload fun(eventName: 'playerBuyDoor', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, door: Entity))
---@overload fun(eventName: 'playerBuyVehicle', identifier: string, callback: fun(ply: Player, vehicle: Vehicle))
---@overload fun(eventName: 'playerBuyVehicle', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, vehicle: Vehicle))
---@overload fun(eventName: 'playerCanChangeTeam', identifier: string, callback: fun(ply: Player, team: number, force: boolean))
---@overload fun(eventName: 'playerCanChangeTeam', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, team: number, force: boolean))
---@overload fun(eventName: 'playerClassVarsApplied', identifier: string, callback: fun(ply: Player))
---@overload fun(eventName: 'playerClassVarsApplied', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player))
---@overload fun(eventName: 'playerDroppedCheque', identifier: string, callback: fun(ply: Player, recipient: Player, amount: number, cheque: Entity))
---@overload fun(eventName: 'playerDroppedCheque', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, recipient: Player, amount: number, cheque: Entity))
---@overload fun(eventName: 'playerDroppedMoney', identifier: string, callback: fun(ply: Player, amount: number, bag: Entity))
---@overload fun(eventName: 'playerDroppedMoney', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, amount: number, bag: Entity))
---@overload fun(eventName: 'playerEnteredLottery', identifier: string, callback: fun(ply: Player))
---@overload fun(eventName: 'playerEnteredLottery', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player))
---@overload fun(eventName: 'playerGaveMoney', identifier: string, callback: fun(ply: Player, recipient: Player, amount: number))
---@overload fun(eventName: 'playerGaveMoney', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, recipient: Player, amount: number))
---@overload fun(eventName: 'playerGetSalary', identifier: string, callback: fun(ply: Player, amount: number))
---@overload fun(eventName: 'playerGetSalary', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, amount: number))
---@overload fun(eventName: 'playerGotLicense', identifier: string, callback: fun(ply: Player, issuer: Player))
---@overload fun(eventName: 'playerGotLicense', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, issuer: Player))
---@overload fun(eventName: 'playerKeysSold', identifier: string, callback: fun(ply: Player, ent: Entity, refund: number))
---@overload fun(eventName: 'playerKeysSold', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, ent: Entity, refund: number))
---@overload fun(eventName: 'playerSellDoor', identifier: string, callback: fun(ply: Player, door: Entity))
---@overload fun(eventName: 'playerSellDoor', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, door: Entity))
---@overload fun(eventName: 'playerSellVehicle', identifier: string, callback: fun(ply: Player, vehicle: Vehicle))
---@overload fun(eventName: 'playerSellVehicle', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, vehicle: Vehicle))
---@overload fun(eventName: 'playerSetAFK', identifier: string, callback: fun(ply: Player, afk: boolean))
---@overload fun(eventName: 'playerSetAFK', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, afk: boolean))
---@overload fun(eventName: 'playerStarved', identifier: string, callback: fun(ply: Player))
---@overload fun(eventName: 'playerStarved', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player))
---@overload fun(eventName: 'playerUnArrested', identifier: string, callback: fun(ply: Player, officer?: Player, teleport?: Vector|boolean))
---@overload fun(eventName: 'playerUnArrested', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, officer?: Player, teleport?: Vector|boolean))
---@overload fun(eventName: 'playerUnWanted', identifier: string, callback: fun(ply: Player, actor?: Player))
---@overload fun(eventName: 'playerUnWanted', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, actor?: Player))
---@overload fun(eventName: 'playerUnWarranted', identifier: string, callback: fun(ply: Player, actor?: Player))
---@overload fun(eventName: 'playerUnWarranted', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, actor?: Player))
---@overload fun(eventName: 'playerWalletChanged', identifier: string, callback: fun(ply: Player, amount: number, previous: number))
---@overload fun(eventName: 'playerWalletChanged', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, amount: number, previous: number))
---@overload fun(eventName: 'playerWanted', identifier: string, callback: fun(ply: Player, actor: Player, reason: string))
---@overload fun(eventName: 'playerWanted', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, actor: Player, reason: string))
---@overload fun(eventName: 'playerWarranted', identifier: string, callback: fun(ply: Player, actor: Player, reason: string))
---@overload fun(eventName: 'playerWarranted', identifier: Entity|Panel|table, callback: fun(self: any, ply: Player, actor: Player, reason: string))
---@overload fun(eventName: 'postLoadCustomDarkRPItems', identifier: string, callback: fun(gamemode?: GM))
---@overload fun(eventName: 'postLoadCustomDarkRPItems', identifier: Entity|Panel|table, callback: fun(self: any, gamemode?: GM))
---@overload fun(eventName: 'teamChanged', identifier: string, callback: fun(before: number, after: number))
---@overload fun(eventName: 'teamChanged', identifier: Entity|Panel|table, callback: fun(self: any, before: number, after: number))
---@param eventName string
---@param identifier any
---@param callback function
function hook.Add(eventName, identifier, callback) end

---@overload fun(eventName: 'CanChangeRPName', ply: Player, name: string): (boolean?, string?)
---@overload fun(eventName: 'DarkRPDBInitialized')
---@overload fun(eventName: 'DarkRPFinishedLoading')
---@overload fun(eventName: 'DarkRPLogPrinted', message: string, color: Color)
---@overload fun(eventName: 'DarkRPPreLoadModules')
---@overload fun(eventName: 'DarkRPStartedLoading')
---@overload fun(eventName: 'DarkRPVarChanged', ply: Player, name: string, old: any, new: any)
---@overload fun(eventName: 'DatabaseInitialized')
---@overload fun(eventName: 'DrawChatIndicator', ply: Player): boolean?
---@overload fun(eventName: 'F4MenuTabs')
---@overload fun(eventName: 'FSpectate_canSpectate', ply: Player, target: Player): boolean?
---@overload fun(eventName: 'FSpectate_start', ply: Player, target: Player)
---@overload fun(eventName: 'FSpectate_stop', ply: Player)
---@overload fun(eventName: 'FTPToPos', ply: Player, pos: Vector)
---@overload fun(eventName: 'HUDDrawDoorData', door: Entity): boolean?
---@overload fun(eventName: 'PostPlayerSay', ply: Player, text: string, teamOnly: boolean, dead: boolean)
---@overload fun(eventName: 'UpdatePlayerSpeed', ply: Player)
---@overload fun(eventName: 'agendaUpdated', ply: Player?, agenda: DarkRP.Agenda, text: string): string?
---@overload fun(eventName: 'calculateNPCKillPay', ply: Player, npc: NPC): number?
---@overload fun(eventName: 'canArrest', officer: Player, suspect: Player): (boolean?, string?)
---@overload fun(eventName: 'canBuyAmmo', ply: Player, item: DarkRP.Ammo): (boolean?, boolean?, string?, number?)
---@overload fun(eventName: 'canBuyCustomEntity', ply: Player, item: DarkRP.CustomEntity): (boolean?, boolean?, string?, number?)
---@overload fun(eventName: 'canBuyPistol', ply: Player, item: DarkRP.Shipment): (boolean?, boolean?, string?, number?)
---@overload fun(eventName: 'canBuyShipment', ply: Player, item: DarkRP.Shipment): (boolean?, boolean?, string?, number?)
---@overload fun(eventName: 'canBuyVehicle', ply: Player, item: DarkRP.Vehicle): (boolean?, boolean?, string?, number?)
---@overload fun(eventName: 'canChangeJob', ply: Player, title: string): (boolean?, string?)
---@overload fun(eventName: 'canChatCommand', ply: Player, command: string, args?: string): boolean?
---@overload fun(eventName: 'canChatSound', ply: Player, match: string, text: string): boolean?
---@overload fun(eventName: 'canDemote', ply: Player, target: Player, reason: string): (boolean?, string?)
---@overload fun(eventName: 'canDropWeapon', ply: Player, weapon: Weapon): boolean?
---@overload fun(eventName: 'canEarnNPCKillPay', ply: Player, npc: NPC): boolean?
---@overload fun(eventName: 'canGiveLicense', ply: Player, target: Player): (boolean?, string?)
---@overload fun(eventName: 'canGoAFK', ply: Player, afk: boolean): (boolean?, string?)
---@overload fun(eventName: 'canKeysLock', ply: Player, ent: Entity): boolean?
---@overload fun(eventName: 'canKeysUnlock', ply: Player, ent: Entity): boolean?
---@overload fun(eventName: 'canPropertyTax', ply: Player, tax: number): (boolean?, number?)
---@overload fun(eventName: 'canRemoveWarrant', target: Player, ply: Player, reason: string): (boolean?, string?)
---@overload fun(eventName: 'canRequestHit', hitman: Player, customer: Player, target: Player, price: number): (boolean?, string?)
---@overload fun(eventName: 'canRequestWarrant', target: Player, ply: Player, reason: string): (boolean?, string?)
---@overload fun(eventName: 'canSeeLogMessage', ply: Player, text: string, color: Color): boolean?
---@overload fun(eventName: 'canSleep', ply: Player, force: boolean): boolean?
---@overload fun(eventName: 'canStartVote', vote: DarkRP.Vote): (boolean?, string?)
---@overload fun(eventName: 'canTax', ply: Player): boolean?
---@overload fun(eventName: 'canTaxEntity', ply: Player, ent: Entity): boolean?
---@overload fun(eventName: 'canUnwant', target: Player, actor: Player): (boolean?, string?)
---@overload fun(eventName: 'canVote', ply: Player, vote: DarkRP.Vote): boolean?
---@overload fun(eventName: 'canWanted', target: Player, actor: Player, reason: string): (boolean?, string?)
---@overload fun(eventName: 'chatHideRecipient', ply: Player): boolean?
---@overload fun(eventName: 'demoteTeam', ply: Player): number?
---@overload fun(eventName: 'getDoorCost', ply: Player, door: Entity): number?
---@overload fun(eventName: 'getVehicleCost', ply: Player, vehicle: Vehicle): number?
---@overload fun(eventName: 'getVoteResults', vote: DarkRP.Vote, yes: number, no: number): number?
---@overload fun(eventName: 'hideSellDoorMessage', ply: Player, ent: Entity): boolean?
---@overload fun(eventName: 'hungerUpdate', ply: Player, energy: number): number?
---@overload fun(eventName: 'loadCustomDarkRPItems')
---@overload fun(eventName: 'lockdownEnded', ply: Player)
---@overload fun(eventName: 'lockdownStarted', ply: Player)
---@overload fun(eventName: 'lotteryEnded', players: Player[])
---@overload fun(eventName: 'lotteryStarted', ply: Player, amount: number)
---@overload fun(eventName: 'onAgendaRemoved', title: string, agenda: DarkRP.Agenda)
---@overload fun(eventName: 'onAllowedToOwnAdded', ply: Player, door: Entity, target: Player)
---@overload fun(eventName: 'onAllowedToOwnRemoved', ply: Player, door: Entity, target: Player)
---@overload fun(eventName: 'onAmmoTypeRemoved', id: number, item: DarkRP.Ammo)
---@overload fun(eventName: 'onChatCommand', ply: Player, command: string, args: string, results: table): (string?, function?)
---@overload fun(eventName: 'onChatSound', ply: Player, match: string, text: string)
---@overload fun(eventName: 'onDemoteGroupRemoved', name: string, group: DarkRP.DemoteGroup)
---@overload fun(eventName: 'onEntityGroupRemoved', name: string, teams: table)
---@overload fun(eventName: 'onEntityRemoved', id: number, item: DarkRP.CustomEntity)
---@overload fun(eventName: 'onFoodItemRemoved', id: number, food: DarkRP.Food)
---@overload fun(eventName: 'onGroupChatRemoved', id: number, check: function)
---@overload fun(eventName: 'onHitAccepted', hitman: Player, target: Player, customer: Player)
---@overload fun(eventName: 'onHitCompleted', hitman: Player, target: Player, customer: Player)
---@overload fun(eventName: 'onHitFailed', hitman: Player, target: Player, message: string)
---@overload fun(eventName: 'onJobRemoved', id: number, job: DarkRP.Job)
---@overload fun(eventName: 'onKeysLocked', door: Entity)
---@overload fun(eventName: 'onKeysUnlocked', door: Entity)
---@overload fun(eventName: 'onNotify', recipient: Player|Player[], messageType: number, duration: number, message: string): boolean?
---@overload fun(eventName: 'onPaidTax', ply: Player, tax: number, money: number)
---@overload fun(eventName: 'onPlayerChangedName', ply: Player, old: string, new: string)
---@overload fun(eventName: 'onPlayerDemoted', source: Player, target: Player, reason: string)
---@overload fun(eventName: 'onPlayerFirstJoined', ply: Player, data: DarkRP.PlayerData): DarkRP.PlayerData?
---@overload fun(eventName: 'onPropertyTax', ply: Player, tax: number, affordable: boolean)
---@overload fun(eventName: 'onShipmentRemoved', id: number, item: DarkRP.Shipment)
---@overload fun(eventName: 'onSimplerrError', error: any)
---@overload fun(eventName: 'onVehicleRemoved', id: number, item: DarkRP.Vehicle)
---@overload fun(eventName: 'onVoteStarted', vote: DarkRP.Vote)
---@overload fun(eventName: 'playerAFKDemoted', ply: Player)
---@overload fun(eventName: 'playerArrested', ply: Player, duration: number, officer?: Player)
---@overload fun(eventName: 'playerBoughtAmmo', ply: Player, item: DarkRP.Ammo, ammo: Entity, cost: number)
---@overload fun(eventName: 'playerBoughtCustomEntity', ply: Player, item: DarkRP.CustomEntity, ent: Entity, cost: number)
---@overload fun(eventName: 'playerBoughtCustomVehicle', ply: Player, item: DarkRP.Vehicle, vehicle: Vehicle, cost: number)
---@overload fun(eventName: 'playerBoughtDoor', ply: Player, ent: Entity, cost: number)
---@overload fun(eventName: 'playerBoughtFood', ply: Player, item: DarkRP.Food, food: Entity, cost: number)
---@overload fun(eventName: 'playerBoughtPistol', ply: Player, item: DarkRP.Shipment, weapon: Weapon, cost: number)
---@overload fun(eventName: 'playerBoughtShipment', ply: Player, item: DarkRP.Shipment, crate: Entity, cost: number)
---@overload fun(eventName: 'playerBoughtVehicle', ply: Player, ent: Vehicle, cost: number)
---@overload fun(eventName: 'playerBuyDoor', ply: Player, door: Entity): (boolean?, string?, boolean?)
---@overload fun(eventName: 'playerBuyVehicle', ply: Player, vehicle: Vehicle): (boolean?, string?, boolean?)
---@overload fun(eventName: 'playerCanChangeTeam', ply: Player, team: number, force: boolean): (boolean?, string?)
---@overload fun(eventName: 'playerClassVarsApplied', ply: Player)
---@overload fun(eventName: 'playerDroppedCheque', ply: Player, recipient: Player, amount: number, cheque: Entity)
---@overload fun(eventName: 'playerDroppedMoney', ply: Player, amount: number, bag: Entity)
---@overload fun(eventName: 'playerEnteredLottery', ply: Player)
---@overload fun(eventName: 'playerGaveMoney', ply: Player, recipient: Player, amount: number)
---@overload fun(eventName: 'playerGetSalary', ply: Player, amount: number): (boolean?, string?, number?)
---@overload fun(eventName: 'playerGotLicense', ply: Player, issuer: Player)
---@overload fun(eventName: 'playerKeysSold', ply: Player, ent: Entity, refund: number)
---@overload fun(eventName: 'playerSellDoor', ply: Player, door: Entity): (boolean?, string?)
---@overload fun(eventName: 'playerSellVehicle', ply: Player, vehicle: Vehicle): (boolean?, string?)
---@overload fun(eventName: 'playerSetAFK', ply: Player, afk: boolean)
---@overload fun(eventName: 'playerStarved', ply: Player)
---@overload fun(eventName: 'playerUnArrested', ply: Player, officer?: Player, teleport?: Vector|boolean)
---@overload fun(eventName: 'playerUnWanted', ply: Player, actor?: Player)
---@overload fun(eventName: 'playerUnWarranted', ply: Player, actor?: Player)
---@overload fun(eventName: 'playerWalletChanged', ply: Player, amount: number, previous: number): number?
---@overload fun(eventName: 'playerWanted', ply: Player, actor: Player, reason: string)
---@overload fun(eventName: 'playerWarranted', ply: Player, actor: Player, reason: string)
---@overload fun(eventName: 'postLoadCustomDarkRPItems', gamemode?: GM)
---@overload fun(eventName: 'teamChanged', before: number, after: number)
---@param eventName string
---@param ... any
---@return any ...
function hook.Run(eventName, ...) end

---@overload fun(eventName: 'CanChangeRPName', gamemode: GM|table|nil, ply: Player, name: string): (boolean?, string?)
---@overload fun(eventName: 'DarkRPDBInitialized', gamemode: GM|table|nil)
---@overload fun(eventName: 'DarkRPFinishedLoading', gamemode: GM|table|nil)
---@overload fun(eventName: 'DarkRPLogPrinted', gamemode: GM|table|nil, message: string, color: Color)
---@overload fun(eventName: 'DarkRPPreLoadModules', gamemode: GM|table|nil)
---@overload fun(eventName: 'DarkRPStartedLoading', gamemode: GM|table|nil)
---@overload fun(eventName: 'DarkRPVarChanged', gamemode: GM|table|nil, ply: Player, name: string, old: any, new: any)
---@overload fun(eventName: 'DatabaseInitialized', gamemode: GM|table|nil)
---@overload fun(eventName: 'DrawChatIndicator', gamemode: GM|table|nil, ply: Player): boolean?
---@overload fun(eventName: 'F4MenuTabs', gamemode: GM|table|nil)
---@overload fun(eventName: 'FSpectate_canSpectate', gamemode: GM|table|nil, ply: Player, target: Player): boolean?
---@overload fun(eventName: 'FSpectate_start', gamemode: GM|table|nil, ply: Player, target: Player)
---@overload fun(eventName: 'FSpectate_stop', gamemode: GM|table|nil, ply: Player)
---@overload fun(eventName: 'FTPToPos', gamemode: GM|table|nil, ply: Player, pos: Vector)
---@overload fun(eventName: 'HUDDrawDoorData', gamemode: GM|table|nil, door: Entity): boolean?
---@overload fun(eventName: 'PostPlayerSay', gamemode: GM|table|nil, ply: Player, text: string, teamOnly: boolean, dead: boolean)
---@overload fun(eventName: 'UpdatePlayerSpeed', gamemode: GM|table|nil, ply: Player)
---@overload fun(eventName: 'agendaUpdated', gamemode: GM|table|nil, ply: Player?, agenda: DarkRP.Agenda, text: string): string?
---@overload fun(eventName: 'calculateNPCKillPay', gamemode: GM|table|nil, ply: Player, npc: NPC): number?
---@overload fun(eventName: 'canArrest', gamemode: GM|table|nil, officer: Player, suspect: Player): (boolean?, string?)
---@overload fun(eventName: 'canBuyAmmo', gamemode: GM|table|nil, ply: Player, item: DarkRP.Ammo): (boolean?, boolean?, string?, number?)
---@overload fun(eventName: 'canBuyCustomEntity', gamemode: GM|table|nil, ply: Player, item: DarkRP.CustomEntity): (boolean?, boolean?, string?, number?)
---@overload fun(eventName: 'canBuyPistol', gamemode: GM|table|nil, ply: Player, item: DarkRP.Shipment): (boolean?, boolean?, string?, number?)
---@overload fun(eventName: 'canBuyShipment', gamemode: GM|table|nil, ply: Player, item: DarkRP.Shipment): (boolean?, boolean?, string?, number?)
---@overload fun(eventName: 'canBuyVehicle', gamemode: GM|table|nil, ply: Player, item: DarkRP.Vehicle): (boolean?, boolean?, string?, number?)
---@overload fun(eventName: 'canChangeJob', gamemode: GM|table|nil, ply: Player, title: string): (boolean?, string?)
---@overload fun(eventName: 'canChatCommand', gamemode: GM|table|nil, ply: Player, command: string, args?: string): boolean?
---@overload fun(eventName: 'canChatSound', gamemode: GM|table|nil, ply: Player, match: string, text: string): boolean?
---@overload fun(eventName: 'canDemote', gamemode: GM|table|nil, ply: Player, target: Player, reason: string): (boolean?, string?)
---@overload fun(eventName: 'canDropWeapon', gamemode: GM|table|nil, ply: Player, weapon: Weapon): boolean?
---@overload fun(eventName: 'canEarnNPCKillPay', gamemode: GM|table|nil, ply: Player, npc: NPC): boolean?
---@overload fun(eventName: 'canGiveLicense', gamemode: GM|table|nil, ply: Player, target: Player): (boolean?, string?)
---@overload fun(eventName: 'canGoAFK', gamemode: GM|table|nil, ply: Player, afk: boolean): (boolean?, string?)
---@overload fun(eventName: 'canKeysLock', gamemode: GM|table|nil, ply: Player, ent: Entity): boolean?
---@overload fun(eventName: 'canKeysUnlock', gamemode: GM|table|nil, ply: Player, ent: Entity): boolean?
---@overload fun(eventName: 'canPropertyTax', gamemode: GM|table|nil, ply: Player, tax: number): (boolean?, number?)
---@overload fun(eventName: 'canRemoveWarrant', gamemode: GM|table|nil, target: Player, ply: Player, reason: string): (boolean?, string?)
---@overload fun(eventName: 'canRequestHit', gamemode: GM|table|nil, hitman: Player, customer: Player, target: Player, price: number): (boolean?, string?)
---@overload fun(eventName: 'canRequestWarrant', gamemode: GM|table|nil, target: Player, ply: Player, reason: string): (boolean?, string?)
---@overload fun(eventName: 'canSeeLogMessage', gamemode: GM|table|nil, ply: Player, text: string, color: Color): boolean?
---@overload fun(eventName: 'canSleep', gamemode: GM|table|nil, ply: Player, force: boolean): boolean?
---@overload fun(eventName: 'canStartVote', gamemode: GM|table|nil, vote: DarkRP.Vote): (boolean?, string?)
---@overload fun(eventName: 'canTax', gamemode: GM|table|nil, ply: Player): boolean?
---@overload fun(eventName: 'canTaxEntity', gamemode: GM|table|nil, ply: Player, ent: Entity): boolean?
---@overload fun(eventName: 'canUnwant', gamemode: GM|table|nil, target: Player, actor: Player): (boolean?, string?)
---@overload fun(eventName: 'canVote', gamemode: GM|table|nil, ply: Player, vote: DarkRP.Vote): boolean?
---@overload fun(eventName: 'canWanted', gamemode: GM|table|nil, target: Player, actor: Player, reason: string): (boolean?, string?)
---@overload fun(eventName: 'chatHideRecipient', gamemode: GM|table|nil, ply: Player): boolean?
---@overload fun(eventName: 'demoteTeam', gamemode: GM|table|nil, ply: Player): number?
---@overload fun(eventName: 'getDoorCost', gamemode: GM|table|nil, ply: Player, door: Entity): number?
---@overload fun(eventName: 'getVehicleCost', gamemode: GM|table|nil, ply: Player, vehicle: Vehicle): number?
---@overload fun(eventName: 'getVoteResults', gamemode: GM|table|nil, vote: DarkRP.Vote, yes: number, no: number): number?
---@overload fun(eventName: 'hideSellDoorMessage', gamemode: GM|table|nil, ply: Player, ent: Entity): boolean?
---@overload fun(eventName: 'hungerUpdate', gamemode: GM|table|nil, ply: Player, energy: number): number?
---@overload fun(eventName: 'loadCustomDarkRPItems', gamemode: GM|table|nil)
---@overload fun(eventName: 'lockdownEnded', gamemode: GM|table|nil, ply: Player)
---@overload fun(eventName: 'lockdownStarted', gamemode: GM|table|nil, ply: Player)
---@overload fun(eventName: 'lotteryEnded', gamemode: GM|table|nil, players: Player[])
---@overload fun(eventName: 'lotteryStarted', gamemode: GM|table|nil, ply: Player, amount: number)
---@overload fun(eventName: 'onAgendaRemoved', gamemode: GM|table|nil, title: string, agenda: DarkRP.Agenda)
---@overload fun(eventName: 'onAllowedToOwnAdded', gamemode: GM|table|nil, ply: Player, door: Entity, target: Player)
---@overload fun(eventName: 'onAllowedToOwnRemoved', gamemode: GM|table|nil, ply: Player, door: Entity, target: Player)
---@overload fun(eventName: 'onAmmoTypeRemoved', gamemode: GM|table|nil, id: number, item: DarkRP.Ammo)
---@overload fun(eventName: 'onChatCommand', gamemode: GM|table|nil, ply: Player, command: string, args: string, results: table): (string?, function?)
---@overload fun(eventName: 'onChatSound', gamemode: GM|table|nil, ply: Player, match: string, text: string)
---@overload fun(eventName: 'onDemoteGroupRemoved', gamemode: GM|table|nil, name: string, group: DarkRP.DemoteGroup)
---@overload fun(eventName: 'onEntityGroupRemoved', gamemode: GM|table|nil, name: string, teams: table)
---@overload fun(eventName: 'onEntityRemoved', gamemode: GM|table|nil, id: number, item: DarkRP.CustomEntity)
---@overload fun(eventName: 'onFoodItemRemoved', gamemode: GM|table|nil, id: number, food: DarkRP.Food)
---@overload fun(eventName: 'onGroupChatRemoved', gamemode: GM|table|nil, id: number, check: function)
---@overload fun(eventName: 'onHitAccepted', gamemode: GM|table|nil, hitman: Player, target: Player, customer: Player)
---@overload fun(eventName: 'onHitCompleted', gamemode: GM|table|nil, hitman: Player, target: Player, customer: Player)
---@overload fun(eventName: 'onHitFailed', gamemode: GM|table|nil, hitman: Player, target: Player, message: string)
---@overload fun(eventName: 'onJobRemoved', gamemode: GM|table|nil, id: number, job: DarkRP.Job)
---@overload fun(eventName: 'onKeysLocked', gamemode: GM|table|nil, door: Entity)
---@overload fun(eventName: 'onKeysUnlocked', gamemode: GM|table|nil, door: Entity)
---@overload fun(eventName: 'onNotify', gamemode: GM|table|nil, recipient: Player|Player[], messageType: number, duration: number, message: string): boolean?
---@overload fun(eventName: 'onPaidTax', gamemode: GM|table|nil, ply: Player, tax: number, money: number)
---@overload fun(eventName: 'onPlayerChangedName', gamemode: GM|table|nil, ply: Player, old: string, new: string)
---@overload fun(eventName: 'onPlayerDemoted', gamemode: GM|table|nil, source: Player, target: Player, reason: string)
---@overload fun(eventName: 'onPlayerFirstJoined', gamemode: GM|table|nil, ply: Player, data: DarkRP.PlayerData): DarkRP.PlayerData?
---@overload fun(eventName: 'onPropertyTax', gamemode: GM|table|nil, ply: Player, tax: number, affordable: boolean)
---@overload fun(eventName: 'onShipmentRemoved', gamemode: GM|table|nil, id: number, item: DarkRP.Shipment)
---@overload fun(eventName: 'onSimplerrError', gamemode: GM|table|nil, error: any)
---@overload fun(eventName: 'onVehicleRemoved', gamemode: GM|table|nil, id: number, item: DarkRP.Vehicle)
---@overload fun(eventName: 'onVoteStarted', gamemode: GM|table|nil, vote: DarkRP.Vote)
---@overload fun(eventName: 'playerAFKDemoted', gamemode: GM|table|nil, ply: Player)
---@overload fun(eventName: 'playerArrested', gamemode: GM|table|nil, ply: Player, duration: number, officer?: Player)
---@overload fun(eventName: 'playerBoughtAmmo', gamemode: GM|table|nil, ply: Player, item: DarkRP.Ammo, ammo: Entity, cost: number)
---@overload fun(eventName: 'playerBoughtCustomEntity', gamemode: GM|table|nil, ply: Player, item: DarkRP.CustomEntity, ent: Entity, cost: number)
---@overload fun(eventName: 'playerBoughtCustomVehicle', gamemode: GM|table|nil, ply: Player, item: DarkRP.Vehicle, vehicle: Vehicle, cost: number)
---@overload fun(eventName: 'playerBoughtDoor', gamemode: GM|table|nil, ply: Player, ent: Entity, cost: number)
---@overload fun(eventName: 'playerBoughtFood', gamemode: GM|table|nil, ply: Player, item: DarkRP.Food, food: Entity, cost: number)
---@overload fun(eventName: 'playerBoughtPistol', gamemode: GM|table|nil, ply: Player, item: DarkRP.Shipment, weapon: Weapon, cost: number)
---@overload fun(eventName: 'playerBoughtShipment', gamemode: GM|table|nil, ply: Player, item: DarkRP.Shipment, crate: Entity, cost: number)
---@overload fun(eventName: 'playerBoughtVehicle', gamemode: GM|table|nil, ply: Player, ent: Vehicle, cost: number)
---@overload fun(eventName: 'playerBuyDoor', gamemode: GM|table|nil, ply: Player, door: Entity): (boolean?, string?, boolean?)
---@overload fun(eventName: 'playerBuyVehicle', gamemode: GM|table|nil, ply: Player, vehicle: Vehicle): (boolean?, string?, boolean?)
---@overload fun(eventName: 'playerCanChangeTeam', gamemode: GM|table|nil, ply: Player, team: number, force: boolean): (boolean?, string?)
---@overload fun(eventName: 'playerClassVarsApplied', gamemode: GM|table|nil, ply: Player)
---@overload fun(eventName: 'playerDroppedCheque', gamemode: GM|table|nil, ply: Player, recipient: Player, amount: number, cheque: Entity)
---@overload fun(eventName: 'playerDroppedMoney', gamemode: GM|table|nil, ply: Player, amount: number, bag: Entity)
---@overload fun(eventName: 'playerEnteredLottery', gamemode: GM|table|nil, ply: Player)
---@overload fun(eventName: 'playerGaveMoney', gamemode: GM|table|nil, ply: Player, recipient: Player, amount: number)
---@overload fun(eventName: 'playerGetSalary', gamemode: GM|table|nil, ply: Player, amount: number): (boolean?, string?, number?)
---@overload fun(eventName: 'playerGotLicense', gamemode: GM|table|nil, ply: Player, issuer: Player)
---@overload fun(eventName: 'playerKeysSold', gamemode: GM|table|nil, ply: Player, ent: Entity, refund: number)
---@overload fun(eventName: 'playerSellDoor', gamemode: GM|table|nil, ply: Player, door: Entity): (boolean?, string?)
---@overload fun(eventName: 'playerSellVehicle', gamemode: GM|table|nil, ply: Player, vehicle: Vehicle): (boolean?, string?)
---@overload fun(eventName: 'playerSetAFK', gamemode: GM|table|nil, ply: Player, afk: boolean)
---@overload fun(eventName: 'playerStarved', gamemode: GM|table|nil, ply: Player)
---@overload fun(eventName: 'playerUnArrested', gamemode: GM|table|nil, ply: Player, officer?: Player, teleport?: Vector|boolean)
---@overload fun(eventName: 'playerUnWanted', gamemode: GM|table|nil, ply: Player, actor?: Player)
---@overload fun(eventName: 'playerUnWarranted', gamemode: GM|table|nil, ply: Player, actor?: Player)
---@overload fun(eventName: 'playerWalletChanged', gamemode: GM|table|nil, ply: Player, amount: number, previous: number): number?
---@overload fun(eventName: 'playerWanted', gamemode: GM|table|nil, ply: Player, actor: Player, reason: string)
---@overload fun(eventName: 'playerWarranted', gamemode: GM|table|nil, ply: Player, actor: Player, reason: string)
---@overload fun(eventName: 'postLoadCustomDarkRPItems', gamemode: GM|table|nil, gamemode?: GM)
---@overload fun(eventName: 'teamChanged', gamemode: GM|table|nil, before: number, after: number)
---@param eventName string
---@param gamemode GM|table|nil
---@param ... any
---@return any ...
function hook.Call(eventName, gamemode, ...) end
