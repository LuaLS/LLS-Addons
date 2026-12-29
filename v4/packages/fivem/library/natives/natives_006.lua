---@meta

---@param key string
function DeleteResourceKvp(key) end

---@param key string
function DeleteResourceKvpNoSync(key) end

---@param ropeId number
function DeleteRope(ropeId) end

---@param vehicleGenerator number
function DeleteScriptVehicleGenerator(vehicleGenerator) end

---@param p0 number
function DeleteStuntJump(p0) end

---@param entity Entity
function DeleteTrain(entity) end

---@param vehicle Vehicle
function DeleteVehicle(vehicle) end

function DeleteWaypoint() end

function DeleteWaypointsFromThisPlayer() end

---@param amount number
---@return boolean
function DepositVc(amount) end

---@param bScriptHostCam boolean
function DestroyAllCams(bScriptHostCam) end

---@param cam Cam
---@param bScriptHostCam boolean
function DestroyCam(cam, bScriptHostCam) end

---@param duiObject number
function DestroyDui(duiObject) end

---@param p0 number
function DestroyItemset(p0) end

function DestroyMobilePhone() end

---@return boolean
function DestroyPlayerInPauseMenu() end

---@param point number
function DestroyTrackedPoint(point) end

---@param cam Cam
function DetachCam(cam) end

---@param vehicle Vehicle
function DetachContainerFromHandlerFrame(vehicle) end

---@param entity Entity
---@param dynamic boolean
---@param collision boolean
function DetachEntity(entity, dynamic, collision) end

---@param vehicle Vehicle
---@param entity Entity
---@return number
function DetachEntityFromCargobob(vehicle, entity) end

---@param pickupObject number
function DetachPortablePickupFromPed(pickupObject) end

---@param ropeId number
---@param entity Entity
function DetachRopeFromEntity(ropeId, entity) end

---@param sceneID number
function DetachSynchronizedScene(sceneID) end

---@param vehicle Vehicle
---@return boolean
function DetachVehicleFromAnyCargobob(vehicle) end

---@param vehicle Vehicle
---@return boolean
function DetachVehicleFromAnyTowTruck(vehicle) end

---@param cargobob number
---@param vehicle Vehicle
function DetachVehicleFromCargobob(cargobob, vehicle) end

---@param towTruck number
---@param vehicle Vehicle
function DetachVehicleFromTowTruck(towTruck, vehicle) end

---@param vehicle Vehicle
function DetachVehicleFromTrailer(vehicle) end

---@param vehicle Vehicle
function DetachVehicleWindscreen(vehicle) end

function DetonateVehiclePhoneExplosiveDevice() end

function DisableAimCamThisUpdate() end

---@param padIndex number
function DisableAllControlActions(padIndex) end

---@param toggle boolean
function DisableAutomaticRespawn(toggle) end

---@return number
function DisableBlipNameForVar() end

---@param entity Entity
function DisableCamCollisionForEntity(entity) end

---@param entity Entity
function DisableCamCollisionForObject(entity) end

function DisableCinematicBonnetCameraThisUpdate() end

---@param padIndex number
---@param control number
---@param disable boolean
function DisableControlAction(padIndex, control, disable) end

function DisableEditorRuntime() end

function DisableFirstPersonCamThisFrame() end

function DisableFrontendThisFrame() end

---@param ped Ped
function DisableHeadBlendPaletteColor(ped) end

---@param hospitalIndex number
---@param toggle boolean
function DisableHospitalRestart(hospitalIndex, toggle) end

---@param state boolean
function DisableIdleCamera(state) end

---@param vehicle Vehicle
---@param propeller number
function DisableIndividualPlanePropeller(vehicle, propeller) end

---@param padIndex number
function DisableInputGroup(padIndex) end

---@param interiorID number
---@param toggle boolean
function DisableInterior(interiorID, toggle) end

---@param interior number
---@param entitySetName string
function DisableInteriorProp(interior, entitySetName) end

function DisableMoonCycleOverride() end

---@param disable boolean
function DisableMultiplayerChat(disable) end

---@param posMinX number
---@param posMinY number
---@param posMinZ number
---@param posMaxX number
---@param posMaxY number
---@param posMaxZ number
---@param bDisable boolean
function DisableNavmeshInArea(posMinX, posMinY, posMinZ, posMaxX, posMaxY, posMaxZ, bDisable) end

function DisableOcclusionThisFrame() end

function DisableOnFootFirstPersonViewThisUpdate() end

---@param ped Ped
function DisablePedHeatscaleOverride(ped) end

---@param ped Ped
---@param shouldDisable boolean
function DisablePedPainAudio(ped, shouldDisable) end

---@param toggle boolean
function DisablePhoneThisFrame(toggle) end

---@param vehicle Vehicle
---@param p1 boolean
---@param p2 boolean
function DisablePlaneAileron(vehicle, p1, p2) end

---@param vehicle Vehicle
---@param propeller number
function DisablePlanePropeller(vehicle, propeller) end

---@param player Player
---@param toggle boolean
function DisablePlayerFiring(player, toggle) end

---@param player Player
function DisablePlayerVehicleRewards(player) end

function DisablePoliceReports() end

---@param policeIndex number
---@param toggle boolean
function DisablePoliceRestart(policeIndex, toggle) end

function DisableRadarThisFrame() end

---@param rawKeyIndex number
---@return boolean
function DisableRawKeyThisFrame(rawKeyIndex) end

function DisableRockstarEditorCameraChanges() end

function DisableScreenblurFade() end

---@param p0 number
function DisableScriptAmbientEffects(p0) end

---@param brainSet number
function DisableScriptBrainSet(brainSet) end

---@param p0 number
function DisableStuntJumpSet(p0) end

function DisableSwitchOutroFx() end

---@param toggle boolean
function DisableVehicleDistantlights(toggle) end

function DisableVehicleFirstPersonCamThisFrame() end

---@param vehicle Vehicle
---@param toggle boolean
function DisableVehicleImpactExplosionActivation(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function DisableVehicleNeonLights(vehicle, toggle) end

---@param state boolean
function DisableVehiclePassengerIdleCamera(state) end

---@param vehicle Vehicle
function DisableVehicleTurretMovementThisFrame(vehicle) end

---@param disabled boolean
---@param weaponHash string|Hash
---@param vehicle Vehicle
---@param owner number
function DisableVehicleWeapon(disabled, weaponHash, vehicle, owner) end

---@param vehicle Vehicle
function DisableVehicleWorldCollision(vehicle) end

---@param state boolean
function DisableWorldhorizonRendering(state) end

---@param display boolean
function DisplayAmmoThisFrame(display) end

---@param toggle boolean
function DisplayAreaName(toggle) end

---@param display boolean
function DisplayCash(display) end

---@param toggle boolean
function DisplayDistantVehicles(toggle) end

---@param shape number
---@param loop boolean
---@param beep boolean
---@param duration number
function DisplayHelpTextFromStringLabel(shape, loop, beep, duration) end

---@param pTextLabel string
---@param bCurvedWindow boolean
function DisplayHelpTextThisFrame(pTextLabel, bCurvedWindow) end

---@param toggle boolean
function DisplayHud(toggle) end

function DisplayHudWhenDeadThisFrame() end

function DisplayHudWhenPausedThisFrame() end

function DisplayJobReport() end

---@param keyboardType number
---@param windowTitle string
---@param description string
---@param defaultText string
---@param defaultConcat1 string
---@param defaultConcat2 string
---@param defaultConcat3 string
---@param maxInputLength number
function DisplayOnscreenKeyboard(keyboardType, windowTitle, description, defaultText, defaultConcat1, defaultConcat2, defaultConcat3, maxInputLength) end

---@param keyboardType number
---@param windowTitle string
---@param description string
---@param defaultText string
---@param defaultConcat1 string
---@param defaultConcat2 string
---@param defaultConcat3 string
---@param defaultConcat4 string
---@param defaultConcat5 string
---@param defaultConcat6 string
---@param defaultConcat7 string
---@param maxInputLength number
function DisplayOnscreenKeyboardWithLongerInitialString(keyboardType, windowTitle, description, defaultText, defaultConcat1, defaultConcat2, defaultConcat3, defaultConcat4, defaultConcat5, defaultConcat6, defaultConcat7, maxInputLength) end

---@param keyboardType number
---@param windowTitle string
---@param description string
---@param defaultText string
---@param defaultConcat1 string
---@param defaultConcat2 string
---@param defaultConcat3 string
---@param defaultConcat4 string
---@param defaultConcat5 string
---@param defaultConcat6 string
---@param defaultConcat7 string
---@param maxInputLength number
function DisplayOnscreenKeyboard_2(keyboardType, windowTitle, description, defaultText, defaultConcat1, defaultConcat2, defaultConcat3, defaultConcat4, defaultConcat5, defaultConcat6, defaultConcat7, maxInputLength) end

---@param toggle boolean
function DisplayPlayerNameTagsOnBlips(toggle) end

---@param toggle boolean
function DisplayRadar(toggle) end

function DisplaySniperScopeThisFrame() end

---@param unk boolean
function DisplaySystemSigninUi(unk) end

---@param scene number
function DisposeSynchronizedScene(scene) end

---@param shouldPlay boolean
function DistantCopCarSirens(shouldPlay) end

function DoAutoSave() end

---@param duration number
function DoScreenFadeIn(duration) end

---@param duration number
function DoScreenFadeOut(duration) end

---@param zoneId number
---@return boolean
function DoesAirDefenseZoneExist(zoneId) end

---@param animDict string
---@return boolean
function DoesAnimDictExist(animDict) end

---@param blip Blip
---@return boolean
function DoesBlipExist(blip) end

---@param blip Blip
---@return boolean
function DoesBlipHaveGpsRoute(blip) end

---@param vehicle Vehicle
---@return boolean
function DoesBoatSinkWhenWrecked(vehicle) end

---@param cam Cam
---@return boolean
function DoesCamExist(cam) end

---@param cargobob number
---@return boolean
function DoesCargobobHavePickUpRope(cargobob) end

---@param cargobob number
---@return boolean
function DoesCargobobHavePickupMagnet(cargobob) end

---@param colShapeId number
---@return boolean
function DoesColshapeExist(colShapeId) end

---@param ped Ped
---@param speechName string
---@param allowBackupPVGs boolean
---@return boolean
function DoesContextExistForThisPed(ped, speechName, allowBackupPVGs) end

---@param cutsceneEntName string
---@param modelHash string|Hash
---@return boolean
function DoesCutsceneEntityExist(cutsceneEntName, modelHash) end

---@param object Object
---@return boolean
function DoesDesObjectExist(object) end

---@param doorHash string|Hash
---@return boolean
function DoesDoorExist(doorHash) end

---@param entity Entity
---@param p2 boolean
---@return boolean
function DoesEntityBelongToThisScript(entity, p2) end

---@param entity Entity
---@return boolean
function DoesEntityExist(entity) end

---@param entity Entity
---@return boolean
function DoesEntityHaveAnimDirector(entity) end

---@param entity Entity
---@return boolean
function DoesEntityHaveDrawable(entity) end

---@param object Object
---@return boolean
function DoesEntityHaveFragInst(object) end

---@param entity Entity
---@return boolean
function DoesEntityHavePhysics(entity) end

---@param entity Entity
---@return boolean
function DoesEntityHaveSkeletonData(entity) end

---@param vehicle Vehicle
---@param extraId number
---@return boolean
function DoesExtraExist(vehicle, extraId) end

---@param groupId number
---@return boolean
function DoesGroupExist(groupId) end

---@param briefValue number
---@return boolean
function DoesLatestBriefStringExist(briefValue) end

---@param p0 number
---@return boolean
function DoesNavmeshBlockingObjectExist(p0) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param hash string|Hash
---@param p5 boolean
---@return boolean
function DoesObjectOfTypeExistAtCoords(x, y, z, radius, hash, p5) end

---@param ptfxHandle number
---@return boolean
function DoesParticleFxLoopedExist(ptfxHandle) end
