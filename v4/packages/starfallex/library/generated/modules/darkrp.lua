---@meta

darkrp = {}

---@param ply Player
---@param amount number
---@return boolean
function darkrp.canAfford(ply, amount) end

---@return boolean
function darkrp.canGiveMoney() end

---@param ply Player
---@param door Entity
---@return boolean?
function darkrp.canKeysLock(ply, door) end

---@param ply Player
---@param door Entity
---@return boolean?
function darkrp.canKeysUnlock(ply, door) end

---@param sender? Player
---@return boolean
function darkrp.canMakeMoneyRequest(sender) end

function darkrp.closeF1Menu() end

function darkrp.closeF4Menu() end

---@param ent Entity
---@return number?
function darkrp.doorIndex(ent) end

---@param doorIndex number
---@return Entity?
function darkrp.doorIndexToEnt(doorIndex) end

---@param amount number
---@return string
function darkrp.formatMoney(amount) end

---@return table
function darkrp.getAvailableVehicles() end

---@return table
function darkrp.getCategories() end

---@return table?
function darkrp.getCustomShipments() end

---@param ply Player
---@param var string
---@return any
function darkrp.getDarkRPVar(ply, var) end

---@param ent Entity
---@return Player?
function darkrp.getDoorOwner(ent) end

---@return table?
function darkrp.getFoodItems() end

---@param ply Player
---@return table
function darkrp.getJobTable(ply) end

---@param ent Entity
---@return string?
function darkrp.getKeysTitle(ent) end

---@return table
function darkrp.getLaws() end

---@param ply Player
---@return number?
function darkrp.getMoney(ply) end

---@param ent Entity
---@return number?
function darkrp.getMoneyAmount(ent) end

---@param ply Player
---@return table
function darkrp.getPocketItems(ply) end

---@param ent Entity
---@return table?
function darkrp.getShipmentContents(ent) end

---@param ent Entity
---@return number?
function darkrp.getShipmentContentsIndex(ent) end

---@param ent Entity
---@return number?
function darkrp.getShipmentCount(ent) end

---@param ply Player
---@return string?
function darkrp.getWantedReason(ply) end

---@param ply Player
---@param amount number
function darkrp.giveMoney(ply, amount) end

---@param ply Player
---@param privilege string
---@return boolean
function darkrp.hasDarkRPPrivilege(ply, privilege) end

---@param ply Player
---@return boolean?
function darkrp.isArrested(ply) end

---@param ply Player
---@return boolean
function darkrp.isCP(ply) end

---@param ply Player
---@return boolean?
function darkrp.isChief(ply) end

---@param ply Player
---@return boolean?
function darkrp.isCook(ply) end

---@param var string
---@return boolean
function darkrp.isDarkRPVarBlacklisted(var) end

---@param ent Entity
---@return boolean
function darkrp.isDoor(ent) end

---@param ply Player
---@return boolean?
function darkrp.isHitman(ply) end

---@param ply Player
---@return boolean
function darkrp.isInRoom(ply) end

---@param ent Entity
---@return boolean
function darkrp.isKeysOwned(ent) end

---@param ent Entity
---@param ply Player
---@return boolean
function darkrp.isKeysOwnedBy(ent, ply) end

---@param ent Entity
---@return boolean
function darkrp.isLocked(ent) end

---@param ply Player
---@return boolean?
function darkrp.isMayor(ply) end

---@param ply Player
---@return boolean?
function darkrp.isMedic(ply) end

---@param ent Entity
---@return boolean
function darkrp.isMoneyBag(ent) end

---@param ply Player
---@return boolean?
function darkrp.isWanted(ply) end

---@return number
function darkrp.jailPosCount() end

---@param ply Player
function darkrp.keysUnOwnAll(ply) end

---@return number
function darkrp.moneyGivingsLeft() end

---@return number
function darkrp.moneyRequestsLeft() end

function darkrp.openF1Menu() end

function darkrp.openF4Menu() end

function darkrp.openKeysMenu() end

function darkrp.openPocketMenu() end

---@param sender Player
---@param receiver Player
---@param amount number
function darkrp.payPlayer(sender, receiver, amount) end

---@param sender Player
---@param amount number
---@param message? string
---@param callbackSuccess? function
---@param callbackFailure? function
---@param receiver? Player
function darkrp.requestMoney(sender, amount, message, callbackSuccess, callbackFailure, receiver) end

---@param ply Player
---@param team? number
---@return number?
function darkrp.teamBanTimeLeft(ply, team) end

function darkrp.toggleF4Menu() end
