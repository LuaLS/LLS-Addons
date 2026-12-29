---@meta

---@param achievement number
---@return boolean
function GiveAchievementToPlayer(achievement) end

---@param ped Ped
---@param weaponHash string|Hash
---@param ammoCount number
---@param bForceInHand boolean
function GiveDelayedWeaponToPed(ped, weaponHash, ammoCount, bForceInHand) end

---@param ped Ped
---@param loadoutHash string|Hash
function GiveLoadoutToPed(ped, loadoutHash) end

---@param ped Ped
---@param cannotRemove boolean
---@param helmetFlag number
---@param textureIndex number
function GivePedHelmet(ped, cannotRemove, helmetFlag, textureIndex) end

---@param ped Ped
function GivePedNmMessage(ped) end

---@param ped Ped
---@param p1 number
function GivePedToPauseMenu(ped, p1) end

---@param player Player
---@param toggle boolean
function GivePlayerRagdollControl(player, toggle) end

---@param ped Ped
---@param weaponHash string|Hash
---@param componentHash string|Hash
function GiveWeaponComponentToPed(ped, weaponHash, componentHash) end

---@param weaponObject number
---@param addonHash string|Hash
function GiveWeaponComponentToWeaponObject(weaponObject, addonHash) end

---@param weaponObject number
---@param ped Ped
function GiveWeaponObjectToPed(weaponObject, ped) end

---@param ped Ped
---@param weaponHash string|Hash
---@param ammoCount number
---@param isHidden boolean
---@param bForceInHand boolean
function GiveWeaponToPed(ped, weaponHash, ammoCount, isHidden, bForceInHand) end

---@return number
function GolfTrailGetMaxHeight() end

---@param p0 number
---@return vector3
function GolfTrailGetVisualControlPoint(p0) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 number
---@param p10 number
---@param p11 number
function GolfTrailSetColour(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11) end

---@param toggle boolean
function GolfTrailSetEnabled(toggle) end

---@param p0 boolean
function GolfTrailSetFacing(p0) end

---@param _type number
---@param xPos number
---@param yPos number
---@param zPos number
---@param p4 number
---@param red number
---@param green number
---@param blue number
---@param alpha number
function GolfTrailSetFixedControlPoint(_type, xPos, yPos, zPos, p4, red, green, blue, alpha) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 boolean
function GolfTrailSetPath(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

---@param p0 number
---@param p1 number
---@param p2 number
function GolfTrailSetRadius(p0, p1, p2) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
function GolfTrailSetShaderParams(p0, p1, p2, p3, p4) end

---@param p0 number
---@param p1 number
function GolfTrailSetTessellation(p0, p1) end

function GrassLodResetScriptAreas() end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param p4 number
---@param p5 number
---@param p6 number
function GrassLodShrinkScriptAreas(x, y, z, radius, p4, p5, p6) end

---@param cam Cam
---@param entity Entity
---@param xRot number
---@param yRot number
---@param zRot number
---@param xOffset number
---@param yOffset number
---@param zOffset number
---@param isRelative boolean
function HardAttachCamToEntity(cam, entity, xRot, yRot, zRot, xOffset, yOffset, zOffset, isRelative) end

---@param cam Cam
---@param ped Ped
---@param boneIndex number
---@param xRot number
---@param yRot number
---@param zRot number
---@param xOffset number
---@param yOffset number
---@param zOffset number
---@param isRelative boolean
function HardAttachCamToPedBone(cam, ped, boneIndex, xRot, yRot, zRot, xOffset, yOffset, zOffset, isRelative) end

---@param achievement number
---@return boolean
function HasAchievementBeenPassed(achievement) end

---@param asset string
---@return boolean
function HasActionModeAssetLoaded(asset) end

---@param slot number
---@return boolean
function HasAdditionalTextLoaded(slot) end

---@param animDict string
---@return boolean
function HasAnimDictLoaded(animDict) end

---@param entity Entity
---@param actionHash string|Hash
---@return boolean
function HasAnimEventFired(entity, actionHash) end

---@param animSet string
---@return boolean
function HasAnimSetLoaded(animSet) end

---@return boolean
function HasAsyncInstallFinished() end

---@return boolean
function HasBgScriptBeenDownloaded() end

---@param x number
---@param y number
---@param z number
---@param p3 number
---@param p4 boolean
---@param p5 boolean
---@return boolean
function HasBulletImpactedInArea(x, y, z, p3, p4, p5) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 boolean
---@param p7 boolean
---@return boolean
function HasBulletImpactedInBox(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param hash string|Hash
---@param amount number
---@return boolean
function HasButtonCombinationJustBeenEntered(hash, amount) end

---@param hash string|Hash
---@return boolean
function HasCheatStringJustBeenEntered(hash) end

---@param clipSet string
---@return boolean
function HasClipSetLoaded(clipSet) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param modelHash string|Hash
---@param p5 number
---@return boolean
function HasClosestObjectOfTypeBeenBroken(p0, p1, p2, p3, modelHash, p5) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param modelHash string|Hash
---@param p5 boolean
---@return boolean
function HasClosestObjectOfTypeBeenCompletelyDestroyed(x, y, z, radius, modelHash, p5) end

---@param unused number
---@return boolean
---@return boolean
function HasCloudRequestsFinished(unused) end

---@param model string|Hash
---@return boolean
function HasCollisionForModelLoaded(model) end

---@param entity Entity
---@return boolean
function HasCollisionLoadedAroundEntity(entity) end

---@param cutsceneName string
---@return boolean
function HasCutFileLoaded(cutsceneName) end

---@return boolean
function HasCutsceneCutThisFrame() end

---@return boolean
function HasCutsceneFinished() end

---@return boolean
function HasCutsceneLoaded() end

---@return boolean
function HasDirectorModeBeenTriggered() end

---@param entity Entity
---@param animDict string
---@param animName string
---@param p3 number
---@return boolean
function HasEntityAnimFinished(entity, animDict, animName, p3) end

---@param entity Entity
---@return boolean
function HasEntityBeenDamagedByAnyObject(entity) end

---@param entity Entity
---@return boolean
function HasEntityBeenDamagedByAnyPed(entity) end

---@param entity Entity
---@return boolean
function HasEntityBeenDamagedByAnyVehicle(entity) end

---@param entity Entity
---@param damager number
---@param bCheckDamagerVehicle boolean
---@return boolean
function HasEntityBeenDamagedByEntity(entity, damager, bCheckDamagerVehicle) end

---@param entity Entity
---@param weaponHash string|Hash
---@param weaponType number
---@return boolean
function HasEntityBeenDamagedByWeapon(entity, weaponHash, weaponType) end

---@param vehicle Vehicle
---@return boolean
function HasEntityBeenMarkedAsNoLongerNeeded(vehicle) end

---@param entity1 number
---@param entity2 number
---@param flags number
---@return boolean
function HasEntityClearLosToEntity(entity1, entity2, flags) end

---@param entity1 number
---@param entity2 number
---@return boolean
function HasEntityClearLosToEntityInFront(entity1, entity2) end

---@param entity1 number
---@param entity2 number
---@param traceType number
---@return number
function HasEntityClearLosToEntity_2(entity1, entity2, traceType) end

---@param entity Entity
---@return boolean
function HasEntityCollidedWithAnything(entity) end

---@return boolean
function HasFilledVehiclePopulation() end

---@param cleanupFlags number
---@return boolean
function HasForceCleanupOccurred(cleanupFlags) end

---@param hudComponent number
---@return boolean
function HasHudScaleformLoaded(hudComponent) end

---@return boolean
function HasLoadedMpDataSet() end

---@return boolean
function HasLoadedSpDataSet() end

---@return boolean
function HasMenuLayoutChangedEventOccurred() end

---@param id number
---@return boolean
function HasMinimapOverlayLoaded(id) end

---@param model string|Hash
---@return boolean
function HasModelLoaded(model) end

---@return boolean
function HasMpGamerTag() end

---@param playerId Player
---@return boolean
function HasMpGamerTagCrewFlagsSet(playerId) end

---@param playerId Player
---@return boolean
function HasMpGamerTag_2(playerId) end

---@return boolean
function HasMultiplayerAudioDataLoaded() end

---@return boolean
function HasMultiplayerAudioDataUnloaded() end

---@param fxName string
---@return boolean
function HasNamedPtfxAssetLoaded(fxName) end

---@param scaleformName string
---@return boolean
function HasNamedScaleformMovieLoaded(scaleformName) end

---@return boolean
function HasNetworkTimeStarted() end

---@param object Object
---@return boolean
function HasObjectBeenBroken(object) end

---@param ped Ped
---@param weaponHash string|Hash
---@param weaponType number
---@return boolean
function HasPedBeenDamagedByWeapon(ped, weaponHash, weaponType) end

---@param ped Ped
---@param weaponHash string|Hash
---@param p2 boolean
---@return boolean
function HasPedGotWeapon(ped, weaponHash, p2) end

---@param ped Ped
---@param weaponHash string|Hash
---@param componentHash string|Hash
---@return boolean
function HasPedGotWeaponComponent(ped, weaponHash, componentHash) end

---@param ped Ped
---@return boolean
function HasPedHeadBlendFinished(ped) end

---@param ped Ped
---@return boolean
function HasPedPreloadPropDataFinished(ped) end

---@param ped Ped
---@return boolean
function HasPedPreloadVariationDataFinished(ped) end

---@param ped Ped
---@param eventId number
---@return boolean
function HasPedReceivedEvent(ped, eventId) end

---@return boolean
function HasPedheadshotImgUploadFailed() end

---@return boolean
function HasPedheadshotImgUploadSucceeded() end

---@param pickup Pickup
---@return boolean
function HasPickupBeenCollected(pickup) end

---@param player Player
---@param ms number
---@param p2 boolean
---@return boolean
function HasPlayerBeenShotByCop(player, ms, p2) end

---@param player Player
---@return boolean
function HasPlayerBeenSpottedInStolenVehicle(player) end

---@param player Player
---@return boolean
function HasPlayerDamagedAtLeastOneNonAnimalPed(player) end

---@param player Player
---@return boolean
function HasPlayerDamagedAtLeastOnePed(player) end

---@param player Player
---@return boolean
function HasPlayerLeftTheWorld(player) end

---@param player Player
---@return boolean
function HasPlayerTeleportFinished(player) end

---@param p0 number
---@return boolean
function HasPreloadModsFinished(p0) end

---@return boolean
function HasPtfxAssetLoaded() end

---@return boolean
function HasResumedFromSuspend() end

---@param scaleformHandle number
---@return boolean
function HasScaleformContainerMovieLoadedIntoParent(scaleformHandle) end

---@param scaleformName string
---@return boolean
function HasScaleformMovieFilenameLoaded(scaleformName) end

---@param scaleformHandle number
---@return boolean
function HasScaleformMovieLoaded(scaleformHandle) end

---@param scaleformName string
---@return boolean
---@return number
function HasScaleformMovieNamedLoaded(scaleformName) end

---@param hudComponent number
---@return boolean
function HasScaleformScriptHudMovieLoaded(hudComponent) end

---@param scriptName string
---@return boolean
function HasScriptLoaded(scriptName) end

---@param scriptHash string|Hash
---@return boolean
function HasScriptWithNameHashLoaded(scriptHash) end

---@param soundId number
---@return boolean
function HasSoundFinished(soundId) end

---@param asset string
---@return boolean
function HasStealthModeAssetLoaded(asset) end

---@param ped Ped
---@return boolean
function HasStreamedPedAssetsLoaded(ped) end

---@param scriptHash string|Hash
---@return boolean
function HasStreamedScriptLoaded(scriptHash) end

---@param textureDict string
---@return boolean
function HasStreamedTextureDictLoaded(textureDict) end

---@param gxt string
---@param slot number
---@return boolean
function HasThisAdditionalTextLoaded(gxt, slot) end

---@param cutsceneName string
---@return boolean
function HasThisCutsceneLoaded(cutsceneName) end

---@return boolean
function HasTunablesBeenDownloaded() end

---@param vehicleAsset number
---@return boolean
function HasVehicleAssetLoaded(vehicleAsset) end

---@param vehicle Vehicle
---@return boolean
function HasVehicleBeenDamagedByBullets(vehicle) end

---@param vehicle Vehicle
---@return boolean
function HasVehicleBeenOwnedByPlayer(vehicle) end

---@param vehicle Vehicle
---@param p1 number
---@return boolean
function HasVehicleGotDecal(vehicle, p1) end

---@param driver number
---@param vehicle Vehicle
---@param weaponHash string|Hash
---@param p3 number
---@return boolean
function HasVehicleGotProjectileAttached(driver, vehicle, weaponHash, p3) end

---@param vehicle Vehicle
---@return boolean
function HasVehicleJumpingAbility(vehicle) end

---@param vehicle Vehicle
---@return boolean
function HasVehicleKersBoost(vehicle) end

---@param vehicle Vehicle
---@return boolean
function HasVehicleParachute(vehicle) end

---@return boolean
function HasVehiclePhoneExplosiveDevice() end

---@param recording number
---@param script string
---@return boolean
function HasVehicleRecordingBeenLoaded(recording, script) end

---@param vehicle Vehicle
---@return boolean
function HasVehicleRocketBoost(vehicle) end

---@param weaponHash string|Hash
---@return boolean
function HasWeaponAssetLoaded(weaponHash) end

---@param weapon number
---@param addonHash string|Hash
---@return boolean
function HasWeaponGotWeaponComponent(weapon, addonHash) end

---@param vehicle Vehicle
---@param seat number
---@return boolean
function HasWeaponReloadingInVehicle(vehicle, seat) end

---@param ped Ped
---@return boolean
function HaveAllStreamingRequestsCompleted(ped) end

---@return boolean
function HaveCreditsReachedEnd() end

---@param vehicle Vehicle
---@return boolean
function HaveVehicleModsStreamedIn(vehicle) end

function HideAreaAndVehicleNameThisFrame() end
