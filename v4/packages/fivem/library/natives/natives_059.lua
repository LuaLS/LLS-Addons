---@meta

---@param modelHash string|Hash
function RemoveModelFromCreatorBudget(modelHash) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param model string|Hash
---@param lazy boolean
function RemoveModelHide(x, y, z, radius, model, lazy) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param oldModelHash string|Hash
---@param newModelHash string|Hash
---@param bLazy boolean
function RemoveModelSwap(x, y, z, radius, oldModelHash, newModelHash, bLazy) end

---@param gamerTagId number
function RemoveMpGamerTag(gamerTagId) end

function RemoveMultiplayerBankCash() end

function RemoveMultiplayerHudCash() end

function RemoveMultiplayerWalletCash() end

---@param fxName string
function RemoveNamedPtfxAsset(fxName) end

---@param p0 number
function RemoveNavmeshBlockingObject(p0) end

function RemoveNavmeshRequiredRegions() end

---@param notificationId number
function RemoveNotification(notificationId) end

---@param object Object
function RemoveObjectHighDetailModel(object) end

---@param ptfxHandle number
---@param p1 boolean
function RemoveParticleFx(ptfxHandle, p1) end

---@param entity Entity
function RemoveParticleFxFromEntity(entity) end

---@param X number
---@param Y number
---@param Z number
---@param radius number
function RemoveParticleFxInRange(X, Y, Z, radius) end

---@param ped Ped
---@param toggle boolean
function RemovePedDefensiveArea(ped, toggle) end

---@param ped Ped
function RemovePedElegantly(ped) end

---@param ped Ped
function RemovePedFromGroup(ped) end

---@param ped Ped
---@param instantly boolean
function RemovePedHelmet(ped, instantly) end

---@param ped Ped
function RemovePedPreferredCoverSet(ped) end

---@param ped Ped
function RemovePedScubaGearNow(ped) end

---@param cargobob number
function RemovePickUpRopeForCargobob(cargobob) end

---@param pickup Pickup
function RemovePickup(pickup) end

---@param player Player
---@param p2 boolean
function RemovePlayerHelmet(player, p2) end

---@param id number
---@param p1 boolean
function RemovePopMultiplierArea(id, p1) end

---@param id number
---@param p1 boolean
function RemovePopMultiplierSphere(id, p1) end

---@param portalSettingsName string
function RemovePortalSettingsOverride(portalSettingsName) end

function RemovePtfxAsset() end

---@param groupHash string|Hash
function RemoveRelationshipGroup(groupHash) end

---@param origTxd string
---@param origTxn string
function RemoveReplaceTexture(origTxd, origTxn) end

---@param speedzone number
---@return boolean
function RemoveRoadNodeSpeedZone(speedzone) end

---@param hudComponent number
function RemoveScaleformScriptHudMovie(hudComponent) end

---@param scenarioBlockingIndex number
---@param bNetwork boolean
function RemoveScenarioBlockingArea(scenarioBlockingIndex, bNetwork) end

function RemoveScenarioBlockingAreas() end

---@param fireHandle number
function RemoveScriptFire(fireHandle) end

---@param event number
---@return boolean
function RemoveShockingEvent(event) end

function RemoveShockingEventSpawnBlockingAreas() end

---@param speedzone number
---@return boolean
function RemoveSpeedZone(speedzone) end

---@param cookie number
function RemoveStateBagChangeHandler(cookie) end

---@param hash string|Hash
---@param p1 boolean
function RemoveStealthKill(hash, p1) end

---@param asset string
function RemoveStealthModeAsset(asset) end

---@param p0 string
function RemoveTcmodifierOverride(p0) end

---@param modifierName string
function RemoveTimecycleModifier(modifierName) end

---@param modifierName string
---@param varName string
function RemoveTimecycleModifierVar(modifierName, varName) end

---@param junctionIndex number
---@return boolean
function RemoveTrackJunction(junctionIndex) end

---@param vehicleAsset number
function RemoveVehicleAsset(vehicleAsset) end

---@param p0 number
function RemoveVehicleCombatAvoidanceArea(p0) end

---@param vehicle Vehicle
---@param p1 number
function RemoveVehicleCrewEmblem(vehicle, p1) end

---@param vehicle Vehicle
function RemoveVehicleHighDetailModel(vehicle) end

---@param vehicle Vehicle
---@param modType number
function RemoveVehicleMod(vehicle, modType) end

---@param recording number
---@param script string
function RemoveVehicleRecording(recording, script) end

---@param vehicle Vehicle
function RemoveVehicleShadowEffect(vehicle) end

---@param vehicle Vehicle
function RemoveVehicleStuckCheck(vehicle) end

---@param vehicle Vehicle
function RemoveVehicleUpsidedownCheck(vehicle) end

---@param vehicle Vehicle
---@param windowIndex number
function RemoveVehicleWindow(vehicle, windowIndex) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param unk number
function RemoveVehiclesFromGeneratorsInArea(x1, y1, z1, x2, y2, z2, unk) end

function RemoveWarningMessageListItems() end

---@param name string
function RemoveWaypointRecording(name) end

---@param weaponHash string|Hash
function RemoveWeaponAsset(weaponHash) end

---@param ped Ped
---@param weaponHash string|Hash
---@param componentHash string|Hash
function RemoveWeaponComponentFromPed(ped, weaponHash, componentHash) end

---@param weaponObject number
---@param addonHash string|Hash
function RemoveWeaponComponentFromWeaponObject(weaponObject, addonHash) end

---@param ped Ped
---@param weaponHash string|Hash
function RemoveWeaponFromPed(ped, weaponHash) end

---@param x number
---@param y number
---@param z number
---@param colorIndex number
function RenderFakePickupGlow(x, y, z, colorIndex) end

---@param bShouldApplyAcrossAllThreads boolean
---@param distanceToBlend number
---@param blendType number
function RenderFirstPersonCam(bShouldApplyAcrossAllThreads, distanceToBlend, blendType) end

---@param render boolean
---@param ease boolean
---@param easeTime number
---@param easeCoordsAnim boolean
---@param p4 boolean
function RenderScriptCams(render, ease, easeTime, easeCoordsAnim, p4) end

---@param hudColorIndex number
---@param hudColorIndex2 number
function ReplaceHudColour(hudColorIndex, hudColorIndex2) end

---@param hudColorIndex number
---@param r number
---@param g number
---@param b number
---@param a number
function ReplaceHudColourWithRgba(hudColorIndex, r, g, b, a) end

---@return number
function ReplayFreeCamGetMaxRange() end

---@param player Player
---@param crimeType number
---@param wantedLvlThresh number
function ReportCrime(player, crimeType, wantedLvlThresh) end

---@param player Player
function ReportPoliceSpottedPlayer(player) end

---@param asset string
function RequestActionModeAsset(asset) end

---@param x number
---@param y number
---@param z number
function RequestAdditionalCollisionAtCoord(x, y, z) end

---@param gxt string
---@param slot number
function RequestAdditionalText(gxt, slot) end

---@param gxt string
---@param slot number
function RequestAdditionalTextForDlc(gxt, slot) end

---@param gxt string
---@param slot number
function RequestAdditionalText_2(gxt, slot) end

---@param bankName string
---@param bOverNetwork boolean
---@return boolean
function RequestAmbientAudioBank(bankName, bOverNetwork) end

---@param animDict string
function RequestAnimDict(animDict) end

---@param animSet string
function RequestAnimSet(animSet) end

---@param clipSet string
function RequestClipSet(clipSet) end

---@param x number
---@param y number
---@param z number
function RequestCollisionAtCoord(x, y, z) end

---@param model string|Hash
function RequestCollisionForModel(model) end

---@param index number
---@return boolean
function RequestCommerceItemImage(index) end

---@param cutsceneName string
function RequestCutFile(cutsceneName) end

---@param cutsceneName string
---@param flags number
function RequestCutscene(cutsceneName, flags) end

---@param cutsceneName string
---@param playbackFlags number
---@param flags number
function RequestCutsceneEx(cutsceneName, playbackFlags, flags) end

---@param cutsceneName string
---@param playbackFlags number
---@param flags number
function RequestCutsceneWithPlaybackList(cutsceneName, playbackFlags, flags) end

---@param hudComponent number
function RequestHudScaleform(hudComponent) end

---@param interior number
---@param roomName string
function RequestInteriorRoomByName(interior, roomName) end

---@param iplName string
function RequestIpl(iplName) end

---@param model string|Hash
function RequestMenuPedModel(model) end

---@param bankName string
---@param bOverNetwork boolean
---@return boolean
function RequestMissionAudioBank(bankName, bOverNetwork) end

---@param model string|Hash
function RequestModel(model) end

---@param interior number
---@param roomName string
function RequestModelsInRoom(interior, roomName) end

---@param fxName string
function RequestNamedPtfxAsset(fxName) end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@return boolean
function RequestPathsPreferAccurateBoundingstruct(x1, y1, x2, y2) end

---@param ped Ped
---@param p1 boolean
function RequestPedVehicleVisibilityTracking(ped, p1) end

---@param ped Ped
function RequestPedVisibilityTracking(ped) end

---@param id number
---@return boolean
function RequestPedheadshotImgUpload(id) end

---@param playerSrc string
---@param skuId number
function RequestPlayerCommerceSession(playerSrc, skuId) end

function RequestPtfxAsset() end

---@param setName string
---@return boolean
function RequestResourceFileSet(setName) end

---@param scaleformName string
---@return number
function RequestScaleformMovie(scaleformName) end

---@param scaleformName string
---@return number
function RequestScaleformMovie3(scaleformName) end

---@param scaleformName string
---@return number
function RequestScaleformMovieInstance(scaleformName) end

---@param scaleformName string
---@return number
function RequestScaleformMovieInteractive(scaleformName) end

---@param scaleformName string
---@return number
function RequestScaleformMovieSkipRenderWhilePaused(scaleformName) end

---@param scaleformName string
---@return number
function RequestScaleformMovieWithIgnoreSuperWidescreen(scaleformName) end

---@param scaleformName string
---@return number
function RequestScaleformMovie_2(scaleformName) end

---@param hudComponent number
function RequestScaleformScriptHudMovie(hudComponent) end

---@param scriptName string
function RequestScript(scriptName) end

---@param bankName string
---@param bOverNetwork boolean
---@return boolean
function RequestScriptAudioBank(bankName, bOverNetwork) end

---@param scriptHash string|Hash
function RequestScriptWithNameHash(scriptHash) end

---@param asset string
function RequestStealthModeAsset(asset) end

---@param scriptHash string|Hash
function RequestStreamedScript(scriptHash) end

---@param textureDict string
---@param p1 boolean
function RequestStreamedTextureDict(textureDict, p1) end

---@param ped Ped
---@param name string
---@return boolean
function RequestTaskMoveNetworkStateTransition(ped, name) end

---@param opponentPed number
function RequestTennisBanks(opponentPed) end

---@param vehicleHash string|Hash
---@param vehicleAsset number
function RequestVehicleAsset(vehicleHash, vehicleAsset) end

---@param vehicle Vehicle
function RequestVehicleDashboardScaleformMovie(vehicle) end

---@param vehicle Vehicle
function RequestVehicleHighDetailModel(vehicle) end

function RequestVehiclePhoneExplosion() end

---@param recording number
---@param script string
function RequestVehicleRecording(recording, script) end

---@param name string
function RequestWaypointRecording(name) end

---@param weaponHash string|Hash
---@param p1 number
---@param p2 number
function RequestWeaponAsset(weaponHash, p1, p2) end

---@param weaponObject number
function RequestWeaponHighDetailModel(weaponObject) end

---@param amount number
function ReserveNetworkLocalObjects(amount) end

---@param amount number
function ReserveNetworkLocalPeds(amount) end

---@param amount number
function ReserveNetworkLocalVehicles(amount) end
