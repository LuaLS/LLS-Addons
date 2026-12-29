---@meta

game = {}

---@param damageOrigin Vector
---@param damageRadius number
---@param damage number
function game.blastDamage(damageOrigin, damageRadius, damage) end

---@param src Vector
---@param dir Vector
---@param damage? number
---@param num? number
---@param force? number
---@param distance? number
---@param spread? Vector
---@param hullSize? number
---@param ignoreEntity? Entity
---@param cb? function
function game.bulletDamage(src, dir, damage, num, force, distance, spread, hullSize, ignoreEntity, cb) end

---@return number
function game.bulletsDPSLeft() end

---@return number
function game.bulletsLeft() end

---@param damage number
---@param num number
---@return boolean
function game.canFireBullets(damage, num) end

---@return string
function game.getActiveGamemode() end

---@param id number
---@return table
function game.getAmmoData(id) end

---@param name string
---@return number
function game.getAmmoID(name) end

---@param id number
---@return number
function game.getAmmoMax(id) end

---@param id number
---@return string
function game.getAmmoName(id) end

---@return string
function game.getHostname() end

---@return string
function game.getIPAddress() end

---@return string
function game.getMap() end

---@return number
function game.getMaxPlayers() end

---@return table
function game.getPlayerModels() end

---@return number
function game.getRealTickInterval() end

---@return Vector, number
function game.getSunInfo() end

---@return number
function game.getTickCount() end

---@return number
function game.getTickInterval() end

---@return number
function game.getTimeScale() end

---@param pos? Vector
---@return Vector
function game.getWindSpeed(pos) end

---@return Entity
function game.getWorld() end

---@return boolean
function game.hasFocus() end

---@return boolean
function game.isDedicated() end

---@return boolean
function game.isLan() end

---@param str string
---@return boolean
function game.isMounted(str) end

---@return boolean
function game.isPauseMenuVisible() end

---@return boolean
function game.isRecordingDemo() end

---@return boolean
function game.isSinglePlayer() end

---@param position Vector
---@return boolean
function game.isSkyboxVisibleFromPoint(position) end

---@return boolean, number
function game.isTimingOut() end

---@param path string
---@return boolean?
function game.modelExists(path) end

---@return number
function game.physicsFrameTime() end

---@return number
function game.realFrameTime() end

---@return number, number
function game.serverFrameTime() end

---@param id string
---@return string
function game.steamIDFrom64(id) end

---@param id string
---@return string
function game.steamIDTo64(id) end
