---@meta

---@class Player: Entity
local Methods = {}

---@param vel Vector
function Methods:addVelocity(vel) end

function Methods:clearPVSPoints() end

---@param weapon Weapon|string
---@param target? Vector
---@param velocity? Vector
function Methods:dropWeapon(weapon, target, velocity) end

---@param vehicle Vehicle
function Methods:enterVehicle(vehicle) end

function Methods:equipSuit() end

function Methods:exitVehicle() end

function Methods:extinguish() end

---@return Weapon
function Methods:getActiveWeapon() end

---@return Vector
function Methods:getAimVector() end

---@param id string|number
---@return number
function Methods:getAmmoCount(id) end

---@return number
function Methods:getAnimationProgress() end

---@return number
function Methods:getAnimationTime() end

---@return number
function Methods:getArmor() end

---@return number
function Methods:getCrouchedWalkSpeed() end

---@return Entity?
function Methods:getDeathRagdoll() end

---@return number
function Methods:getDeaths() end

---@return number
function Methods:getDuckSpeed() end

---@return Entity
function Methods:getEntityInUse() end

---@return Starfall.TraceResult
function Methods:getEyeTrace() end

---@return number
function Methods:getFOV() end

---@return number
function Methods:getFrags() end

---@return number
function Methods:getFriction() end

---@return string
function Methods:getFriendStatus() end

---@return Vector, Vector
function Methods:getHull() end

---@return Vector, Vector
function Methods:getHullDuck() end

---@return number
function Methods:getJumpPower() end

---@return number
function Methods:getLadderClimbSpeed() end

---@return number
function Methods:getMaxArmor() end

---@return number
function Methods:getMaxSpeed() end

---@return string
function Methods:getName() end

---@return number
function Methods:getPacketLoss() end

---@return number
function Methods:getPing() end

---@return Vector
function Methods:getPlayerColor() end

---@return number
function Methods:getRunSpeed() end

---@return Vector
function Methods:getShootPos() end

---@return number
function Methods:getSlowWalkSpeed() end

---@return string
function Methods:getSteamID() end

---@param owner? boolean
---@return string
function Methods:getSteamID64(owner) end

---@return number
function Methods:getStepSize() end

---@return number
function Methods:getSuitPower() end

---@return number
function Methods:getTeam() end

---@return string
function Methods:getTeamName() end

---@return number
function Methods:getTimeConnected() end

---@return number
function Methods:getTimeoutSeconds() end

---@return number
function Methods:getUnDuckSpeed() end

---@return string
function Methods:getUserGroup() end

---@return number
function Methods:getUserID() end

---@return Vehicle
function Methods:getVehicle() end

---@return Entity
function Methods:getViewEntity() end

---@return Entity
function Methods:getViewModel() end

---@return Angle
function Methods:getViewPunchAngles() end

---@return number
function Methods:getWalkSpeed() end

---@param wep string
---@return Weapon
function Methods:getWeapon(wep) end

---@return Vector
function Methods:getWeaponColor() end

---@return Weapon[]
function Methods:getWeapons() end

---@param weapon string
---@param noAmmo? boolean
---@return Weapon
function Methods:giveWeapon(weapon, noAmmo) end

---@return boolean
function Methods:hasGodMode() end

---@param length number
---@param radius? number
function Methods:ignite(length, radius) end

---@return boolean
function Methods:inVehicle() end

---@return boolean
function Methods:isAdmin() end

---@return boolean
function Methods:isAlive() end

---@return boolean
function Methods:isBot() end

---@return boolean
function Methods:isConnected() end

---@return boolean
function Methods:isCrouching() end

---@return boolean
function Methods:isFlashlightOn() end

---@return boolean
function Methods:isFrozen() end

---@return boolean
function Methods:isHUDActive() end

---@return boolean
function Methods:isMuted() end

---@return boolean
function Methods:isNoclipped() end

---@return boolean
function Methods:isPlayingAnimation() end

---@return boolean
function Methods:isPlayingTaunt() end

---@return boolean
function Methods:isSpeaking() end

---@return boolean
function Methods:isSprinting() end

---@return boolean
function Methods:isSuitEquipped() end

---@return boolean
function Methods:isSuperAdmin() end

---@return boolean
function Methods:isTimingOut() end

---@return boolean
function Methods:isTyping() end

---@param groupName string
---@return boolean
function Methods:isUserGroup(groupName) end

---@return boolean
function Methods:isWalking() end

---@param key number
---@return boolean
function Methods:keyDown(key) end

---@param key number
---@return boolean
function Methods:keyDownLast(key) end

---@param key number
---@return boolean
function Methods:keyPressed(key) end

---@param key number
---@return boolean
function Methods:keyReleased(key) end

function Methods:kill() end

---@return number
function Methods:lastHitGroup() end

---@param animation string|number
---@param loop? boolean
---@param slot? number
---@param weight? number
function Methods:playGesture(animation, loop, slot, weight) end

function Methods:removeSuit() end

function Methods:resetAnimation() end

---@param slot? number
function Methods:resetGesture(slot) end

---@param text string
---@param teamOnly? boolean
function Methods:say(text, teamOnly) end

---@param amount number
---@param ammoType number|string
function Methods:setAmmo(amount, ammoType) end

---@param seq number|string
---@param progress? number
---@param rate? number
---@param loop? boolean
---@param auto_advance? boolean
---@param act? number|string
function Methods:setAnimation(seq, progress, rate, loop, auto_advance, act) end

---@param act? number|string
function Methods:setAnimationActivity(act) end

---@param auto_advance boolean
function Methods:setAnimationAutoAdvance(auto_advance) end

---@param bounce boolean
function Methods:setAnimationBounce(bounce) end

---@param loop boolean
function Methods:setAnimationLoop(loop) end

---@param progress number
function Methods:setAnimationProgress(progress) end

---@param min number
---@param max number
function Methods:setAnimationRange(min, max) end

---@param rate number
function Methods:setAnimationRate(rate) end

---@param time number
function Methods:setAnimationTime(time) end

---@param val number
function Methods:setArmor(val) end

---@param val number
function Methods:setCrouchedWalkSpeed(val) end

---@param val number
function Methods:setDuckSpeed(val) end

---@param ang Angle
function Methods:setEyeAngles(ang) end

---@param val number
function Methods:setFriction(val) end

---@param slot? number
---@param weight? number
function Methods:setGestureWeight(slot, weight) end

---@param multiplier number
function Methods:setGravity(multiplier) end

---@param val number
function Methods:setHealth(val) end

---@param val number
function Methods:setJumpPower(val) end

---@param val number
function Methods:setLadderClimbSpeed(val) end

---@param val number
function Methods:setMaxArmor(val) end

---@param val number
function Methods:setMaxHealth(val) end

---@param val number
function Methods:setMaxSpeed(val) end

---@param scale number
function Methods:setModelScale(scale) end

---@param ID number
---@param position? Vector
function Methods:setPVSPoint(ID, position) end

---@param vec Vector
---@param revive? boolean
function Methods:setPos(vec, revive) end

---@param val number
function Methods:setRunSpeed(val) end

---@param val number
function Methods:setSlowWalkSpeed(val) end

---@param val number
function Methods:setStepSize(val) end

---@param val number
function Methods:setSuitPower(val) end

---@param val number
function Methods:setUnDuckSpeed(val) end

---@param ent? Entity
function Methods:setViewEntity(ent) end

---@param val number
function Methods:setWalkSpeed(val) end

---@param col Vector
function Methods:setWeaponColor(col) end

---@return boolean
function Methods:shouldDrawLocalPlayer() end

function Methods:stripAmmo() end

---@param weapon string
function Methods:stripWeapon(weapon) end

function Methods:stripWeapons() end

---@return number
function Methods:voiceVolume() end
