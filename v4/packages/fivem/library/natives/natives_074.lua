---@meta

---@param character number
---@param p1 boolean
---@return number
function SetupShopPedOutfitQuery(character, p1) end

---@param cam Cam
---@param shakeName string
---@param intensity number
function ShakeCam(cam, shakeName, intensity) end

---@param shakeName string
---@param intensity number
function ShakeCinematicCam(shakeName, intensity) end

---@param shakeName string
---@param intensity number
function ShakeGameplayCam(shakeName, intensity) end

---@param p0 string
---@param p1 number
function ShakeScriptGlobal(p0, p1) end

---@param entity Entity
function ShapeTestResultEntity(entity) end

---@param value number
---@param bitShift number
---@return number
function ShiftLeft(value, bitShift) end

---@param value number
---@param bitShift number
---@return number
function ShiftRight(value, bitShift) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param damage number
---@param pureAccuracy boolean
---@param weaponHash string|Hash
---@param ownerPed number
---@param isAudible boolean
---@param isInvisible boolean
---@param speed number
function ShootSingleBulletBetweenCoords(x1, y1, z1, x2, y2, z2, damage, pureAccuracy, weaponHash, ownerPed, isAudible, isInvisible, speed) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param damage number
---@param p7 boolean
---@param weaponHash string|Hash
---@param ownerPed number
---@param isAudible boolean
---@param isInvisible boolean
---@param speed number
---@param entity Entity
function ShootSingleBulletBetweenCoordsIgnoreEntity(x1, y1, z1, x2, y2, z2, damage, p7, weaponHash, ownerPed, isAudible, isInvisible, speed, entity) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param damage number
---@param p7 boolean
---@param weaponHash string|Hash
---@param ownerPed number
---@param isAudible boolean
---@param isInvisible boolean
---@param speed number
---@param entity Entity
---@param p14 boolean
---@param p15 boolean
---@param p16 boolean
---@param p17 boolean
function ShootSingleBulletBetweenCoordsIgnoreEntityNew(x1, y1, z1, x2, y2, z2, damage, p7, weaponHash, ownerPed, isAudible, isInvisible, speed, entity, p14, p15, p16, p17) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param damage number
---@param p7 boolean
---@param weaponHash string|Hash
---@param ownerPed number
---@param isAudible boolean
---@param isInvisible boolean
---@param speed number
---@param entity Entity
function ShootSingleBulletBetweenCoordsPresetParams(x1, y1, z1, x2, y2, z2, damage, p7, weaponHash, ownerPed, isAudible, isInvisible, speed, entity) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param damage number
---@param p7 boolean
---@param weaponHash string|Hash
---@param ownerPed number
---@param isAudible boolean
---@param isInvisible boolean
---@param speed number
---@param entity Entity
---@param p14 boolean
---@param p15 boolean
---@param p16 boolean
---@param p17 boolean
function ShootSingleBulletBetweenCoordsWithExtraParams(x1, y1, z1, x2, y2, z2, damage, p7, weaponHash, ownerPed, isAudible, isInvisible, speed, entity, p14, p15, p16, p17) end

---@return boolean
function ShouldUseMetricMeasurements() end

---@param toggle boolean
function ShowContactInstructionalButton(toggle) end

---@param blip Blip
---@param toggle boolean
function ShowCrewIndicatorOnBlip(blip, toggle) end

function ShowCursorThisFrame() end

---@param blip Blip
---@param toggle boolean
function ShowFriendIndicatorOnBlip(blip, toggle) end

---@param blip Blip
---@param toggle boolean
function ShowHasCompletedIndicatorOnBlip(blip, toggle) end

---@param blip Blip
---@param toggle boolean
function ShowHeadingIndicatorOnBlip(blip, toggle) end

---@param blip Blip
---@param toggle boolean
function ShowHeightOnBlip(blip, toggle) end

---@param id number
function ShowHudComponentThisFrame(id) end

---@param busySpinnerType number
function ShowLoadingPrompt(busySpinnerType) end

---@param blip Blip
---@param _number number
function ShowNumberOnBlip(blip, _number) end

---@param blip Blip
---@param toggle boolean
function ShowOutlineIndicatorOnBlip(blip, toggle) end

---@param toggle boolean
function ShowPedInPauseMenu(toggle) end

---@param toggle boolean
function ShowPurchaseInstructionalButton(toggle) end

---@param id number
function ShowScriptedHudComponentThisFrame(id) end

function ShowSigninUi() end

function ShowSocialClubLegalScreen() end

---@param p0 boolean
function ShowStartMissionInstructionalButton(p0) end

---@param blip Blip
---@param toggle boolean
function ShowTickOnBlip(blip, toggle) end

---@param show boolean
function ShowWeaponWheel(show) end

function ShutdownAndLaunchSinglePlayerGame() end

---@return boolean
function ShutdownAndLoadMostRecentSave() end

function ShutdownCreatorBudget() end

function ShutdownLoadingScreen() end

function ShutdownLoadingScreenNui() end

---@param player Player
---@param amount number
---@param gaitType number
---@param rotationSpeed number
---@param p4 boolean
---@param p5 boolean
function SimulatePlayerInputGait(player, amount, gaitType, rotationSpeed, p4, p5) end

---@param value number
---@return number
function Sin(value) end

---@param method_return number
---@return string
function SittingTv(method_return) end

function SkipRadioForward() end

---@param vehicle Vehicle
---@param time number
function SkipTimeInPlaybackRecordedVehicle(vehicle, time) end

---@param vehicle Vehicle
function SkipToEndAndStopPlaybackRecordedVehicle(vehicle) end

function SkipToNextScriptedConversationLine() end

---@param t number
---@param x number
---@param y number
---@param z number
---@param w number
---@param x1 number
---@param y1 number
---@param z1 number
---@param w1 number
---@return number
---@return number
---@return number
---@return number
function SlerpNearQuaternion(t, x, y, z, w, x1, y1, z1, w1) end

---@param object Object
---@param toX number
---@param toY number
---@param toZ number
---@param speedX number
---@param speedY number
---@param speedZ number
---@param collision boolean
---@return boolean
function SlideObject(object, toX, toY, toZ, speedX, speedY, speedZ, collision) end

---@param vehicle Vehicle
---@param windowIndex number
function SmashVehicleWindow(vehicle, windowIndex) end

---@param vehicle Vehicle
function SoundVehicleHornThisFrame(vehicle) end

function SpawnpointsCancelSearch() end

---@return number
function SpawnpointsGetNumSearchResults() end

---@param randomInt number
---@return number
---@return number
---@return number
function SpawnpointsGetSearchResult(randomInt) end

---@param p0 number
---@param p1? number
---@return number
function SpawnpointsGetSearchResultFlags(p0, p1) end

---@return boolean
function SpawnpointsIsSearchActive() end

---@return boolean
function SpawnpointsIsSearchComplete() end

---@return boolean
function SpawnpointsIsSearchFailed() end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param interiorFlags number
---@param scale number
---@param duration number
function SpawnpointsStartSearch(p0, p1, p2, p3, p4, interiorFlags, scale, duration) end

---@param x number
---@param y number
---@param z number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param interiorFlags number
---@param scale number
---@param duration number
function SpawnpointsStartSearchInAngledArea(x, y, z, p3, p4, p5, p6, interiorFlags, scale, duration) end

---@param player Player
function SpecialAbilityActivate(player) end

---@param player Player
---@param p1 number
---@param p2 boolean
function SpecialAbilityChargeAbsolute(player, p1, p2) end

---@param player Player
---@param p2 number
function SpecialAbilityChargeContinuous(player, p2) end

---@param player Player
---@param p1 boolean
---@param p2 boolean
function SpecialAbilityChargeLarge(player, p1, p2) end

---@param player Player
---@param p1 boolean
---@param p2 boolean
function SpecialAbilityChargeMedium(player, p1, p2) end

---@param player Player
---@param normalizedValue number
---@param p2 boolean
function SpecialAbilityChargeNormalized(player, normalizedValue, p2) end

---@param player Player
function SpecialAbilityChargeOnMissionFailed(player) end

---@param player Player
---@param p1 boolean
---@param p2 boolean
function SpecialAbilityChargeSmall(player, p1, p2) end

---@param player Player
function SpecialAbilityDeactivate(player) end

---@param player Player
function SpecialAbilityDeactivateFast(player) end

---@param p0 number
function SpecialAbilityDeplete(p0) end

---@param player Player
---@param p1 boolean
function SpecialAbilityDepleteMeter(player, p1) end

---@param player Player
---@param p1 boolean
function SpecialAbilityFillMeter(player, p1) end

---@param playerModel string|Hash
function SpecialAbilityLock(playerModel) end

---@param player Player
function SpecialAbilityReset(player) end

---@param playerModel string|Hash
function SpecialAbilityUnlock(playerModel) end

---@param x number
---@param y number
---@param z number
function SpecialFrontendEqual(x, y, z) end

---@param ped Ped
---@param noCollisionUntilClear boolean
function SpecialFunctionDoNotUse(ped, noCollisionUntilClear) end

---@param value number
---@return number
function Sqrt(value) end

---@param vehicle Vehicle
---@param entity Entity
---@param p2 number
function StabiliseEntityAttachedToHeli(vehicle, entity, p2) end

---@param alarmName string
---@param skipStartup boolean
function StartAlarm(alarmName, skipStartup) end

---@param scene string
---@return boolean
function StartAudioScene(scene) end

function StartBenchmarkRecording() end

---@param flags number
function StartCutscene(flags) end

---@param x number
---@param y number
---@param z number
---@param flags number
function StartCutsceneAtCoords(x, y, z, flags) end

---@param entity Entity
---@return number
function StartEntityFire(entity) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param flags number
---@param entity Entity
---@param p8 number
---@return number
function StartExpensiveSynchronousShapeTestLosProbe(x1, y1, z1, x2, y2, z2, flags, entity, p8) end

---@param resourceName string
---@param prefix string
---@return number
function StartFindExternalKvp(resourceName, prefix) end

---@param prefix string
---@return number
function StartFindKvp(prefix) end

---@param duration number
function StartFiringAmnesty(duration) end

---@param hudColor number
---@param displayOnFoot boolean
---@param followPlayer boolean
function StartGpsCustomRoute(hudColor, displayOnFoot, followPlayer) end

---@param hudColor number
---@param routeFromPlayer boolean
---@param displayOnFoot boolean
function StartGpsMultiRoute(hudColor, routeFromPlayer, displayOnFoot) end

---@param effectName string
---@param entity Entity
---@param xOffset number
---@param yOffset number
---@param zOffset number
---@param xRot number
---@param yRot number
---@param zRot number
---@param scale number
---@param xAxis boolean
---@param yAxis boolean
---@param zAxis boolean
---@return number
function StartNetworkedParticleFxLoopedOnEntity(effectName, entity, xOffset, yOffset, zOffset, xRot, yRot, zRot, scale, xAxis, yAxis, zAxis) end

---@param effectName string
---@param entity Entity
---@param xOffset number
---@param yOffset number
---@param zOffset number
---@param xRot number
---@param yRot number
---@param zRot number
---@param boneIndex number
---@param scale number
---@param xAxis boolean
---@param yAxis boolean
---@param zAxis boolean
---@return number
function StartNetworkedParticleFxLoopedOnEntityBone(effectName, entity, xOffset, yOffset, zOffset, xRot, yRot, zRot, boneIndex, scale, xAxis, yAxis, zAxis) end

---@param effectName string
---@param xPos number
---@param yPos number
---@param zPos number
---@param xRot number
---@param yRot number
---@param zRot number
---@param scale number
---@param xAxis boolean
---@param yAxis boolean
---@param zAxis boolean
---@return boolean
function StartNetworkedParticleFxNonLoopedAtCoord(effectName, xPos, yPos, zPos, xRot, yRot, zRot, scale, xAxis, yAxis, zAxis) end

---@param effectName string
---@param entity Entity
---@param offsetX number
---@param offsetY number
---@param offsetZ number
---@param rotX number
---@param rotY number
---@param rotZ number
---@param scale number
---@param axisX boolean
---@param axisY boolean
---@param axisZ boolean
---@return boolean
function StartNetworkedParticleFxNonLoopedOnEntity(effectName, entity, offsetX, offsetY, offsetZ, rotX, rotY, rotZ, scale, axisX, axisY, axisZ) end

---@param effectName string
---@param entity Entity
---@param offsetX number
---@param offsetY number
---@param offsetZ number
---@param rotX number
---@param rotY number
---@param rotZ number
---@param boneIndex number
---@param scale number
---@param axisX boolean
---@param axisY boolean
---@param axisZ boolean
---@return boolean
function StartNetworkedParticleFxNonLoopedOnEntityBone(effectName, entity, offsetX, offsetY, offsetZ, rotX, rotY, rotZ, boneIndex, scale, axisX, axisY, axisZ) end

---@param effectName string
---@param ped Ped
---@param offsetX number
---@param offsetY number
---@param offsetZ number
---@param rotX number
---@param rotY number
---@param rotZ number
---@param boneIndex number
---@param scale number
---@param axisX boolean
---@param axisY boolean
---@param axisZ boolean
---@return boolean
function StartNetworkedParticleFxNonLoopedOnPedBone(effectName, ped, offsetX, offsetY, offsetZ, rotX, rotY, rotZ, boneIndex, scale, axisX, axisY, axisZ) end

---@param scriptName string
---@param stackSize number
---@return number
function StartNewScript(scriptName, stackSize) end

---@param scriptName string
---@param argCount number
---@param stackSize number
---@return number
---@return number
function StartNewScriptWithArgs(scriptName, argCount, stackSize) end

---@param scriptHash string|Hash
---@param stackSize number
---@return number
function StartNewScriptWithNameHash(scriptHash, stackSize) end

---@param scriptHash string|Hash
---@param argCount number
---@param stackSize number
---@return number
---@return number
function StartNewScriptWithNameHashAndArgs(scriptHash, argCount, stackSize) end

---@param scriptHash string|Hash
---@param stackSize number
---@return number
function StartNewStreamedScript(scriptHash, stackSize) end

---@param scriptHash string|Hash
---@param argCount number
---@param stackSize number
---@return number
---@return number
function StartNewStreamedScriptWithArgs(scriptHash, argCount, stackSize) end

---@param effectName string
---@param x number
---@param y number
---@param z number
---@param xRot number
---@param yRot number
---@param zRot number
---@param scale number
---@param xAxis boolean
---@param yAxis boolean
---@param zAxis boolean
---@param p11 boolean
---@return number
function StartParticleFxLoopedAtCoord(effectName, x, y, z, xRot, yRot, zRot, scale, xAxis, yAxis, zAxis, p11) end

---@param effectName string
---@param entity Entity
---@param xOffset number
---@param yOffset number
---@param zOffset number
---@param xRot number
---@param yRot number
---@param zRot number
---@param scale number
---@param xAxis boolean
---@param yAxis boolean
---@param zAxis boolean
---@return number
function StartParticleFxLoopedOnEntity(effectName, entity, xOffset, yOffset, zOffset, xRot, yRot, zRot, scale, xAxis, yAxis, zAxis) end

---@param effectName string
---@param entity Entity
---@param xOffset number
---@param yOffset number
---@param zOffset number
---@param xRot number
---@param yRot number
---@param zRot number
---@param boneIndex number
---@param scale number
---@param xAxis boolean
---@param yAxis boolean
---@param zAxis boolean
---@return number
function StartParticleFxLoopedOnEntityBone(effectName, entity, xOffset, yOffset, zOffset, xRot, yRot, zRot, boneIndex, scale, xAxis, yAxis, zAxis) end

---@param effectName string
---@param entity Entity
---@param xOffset number
---@param yOffset number
---@param zOffset number
---@param xRot number
---@param yRot number
---@param zRot number
---@param boneIndex number
---@param scale number
---@param xAxis boolean
---@param yAxis boolean
---@param zAxis boolean
---@return number
function StartParticleFxLoopedOnEntityBone_2(effectName, entity, xOffset, yOffset, zOffset, xRot, yRot, zRot, boneIndex, scale, xAxis, yAxis, zAxis) end

---@param effectName string
---@param entity Entity
---@param xOffset number
---@param yOffset number
---@param zOffset number
---@param xRot number
---@param yRot number
---@param zRot number
---@param scale number
---@param xAxis boolean
---@param yAxis boolean
---@param zAxis boolean
---@return number
function StartParticleFxLoopedOnEntity_2(effectName, entity, xOffset, yOffset, zOffset, xRot, yRot, zRot, scale, xAxis, yAxis, zAxis) end

---@param effectName string
---@param ped Ped
---@param xOffset number
---@param yOffset number
---@param zOffset number
---@param xRot number
---@param yRot number
---@param zRot number
---@param boneIndex number
---@param scale number
---@param xAxis boolean
---@param yAxis boolean
---@param zAxis boolean
---@return number
function StartParticleFxLoopedOnPedBone(effectName, ped, xOffset, yOffset, zOffset, xRot, yRot, zRot, boneIndex, scale, xAxis, yAxis, zAxis) end

---@param effectName string
---@param xPos number
---@param yPos number
---@param zPos number
---@param xRot number
---@param yRot number
---@param zRot number
---@param scale number
---@param xAxis boolean
---@param yAxis boolean
---@param zAxis boolean
---@return number
function StartParticleFxNonLoopedAtCoord(effectName, xPos, yPos, zPos, xRot, yRot, zRot, scale, xAxis, yAxis, zAxis) end

---@param effectName string
---@param xPos number
---@param yPos number
---@param zPos number
---@param xRot number
---@param yRot number
---@param zRot number
---@param scale number
---@param xAxis boolean
---@param yAxis boolean
---@param zAxis boolean
---@return boolean
function StartParticleFxNonLoopedAtCoord_2(effectName, xPos, yPos, zPos, xRot, yRot, zRot, scale, xAxis, yAxis, zAxis) end

---@param effectName string
---@param entity Entity
---@param offsetX number
---@param offsetY number
---@param offsetZ number
---@param rotX number
---@param rotY number
---@param rotZ number
---@param scale number
---@param axisX boolean
---@param axisY boolean
---@param axisZ boolean
---@return boolean
function StartParticleFxNonLoopedOnEntity(effectName, entity, offsetX, offsetY, offsetZ, rotX, rotY, rotZ, scale, axisX, axisY, axisZ) end

---@param effectName string
---@param entity Entity
---@param offsetX number
---@param offsetY number
---@param offsetZ number
---@param rotX number
---@param rotY number
---@param rotZ number
---@param scale number
---@param axisX boolean
---@param axisY boolean
---@param axisZ boolean
---@return boolean
function StartParticleFxNonLoopedOnEntity_2(effectName, entity, offsetX, offsetY, offsetZ, rotX, rotY, rotZ, scale, axisX, axisY, axisZ) end

---@param effectName string
---@param ped Ped
---@param offsetX number
---@param offsetY number
---@param offsetZ number
---@param rotX number
---@param rotY number
---@param rotZ number
---@param boneIndex number
---@param scale number
---@param axisX boolean
---@param axisY boolean
---@param axisZ boolean
---@return boolean
function StartParticleFxNonLoopedOnPedBone(effectName, ped, offsetX, offsetY, offsetZ, rotX, rotY, rotZ, boneIndex, scale, axisX, axisY, axisZ) end

---@param effectName string
---@param ped Ped
---@param offsetX number
---@param offsetY number
---@param offsetZ number
---@param rotX number
---@param rotY number
---@param rotZ number
---@param boneIndex number
---@param scale number
---@param axisX boolean
---@param axisY boolean
---@param axisZ boolean
---@return boolean
function StartParticleFxNonLoopedOnPedBone_2(effectName, ped, offsetX, offsetY, offsetZ, rotX, rotY, rotZ, boneIndex, scale, axisX, axisY, axisZ) end

---@param p0 number
function StartPetrolTrailDecals(p0) end

---@param vehicle Vehicle
---@param recording number
---@param script string
---@param p3 boolean
function StartPlaybackRecordedVehicle(vehicle, recording, script, p3) end

---@param vehicle Vehicle
---@param recording number
---@param script string
---@param speed number
---@param drivingStyle number
function StartPlaybackRecordedVehicleUsingAi(vehicle, recording, script, speed, drivingStyle) end

---@param vehicle Vehicle
---@param recording number
---@param script string
---@param flags number
---@param time number
---@param drivingStyle number
function StartPlaybackRecordedVehicleWithFlags(vehicle, recording, script, flags, time, drivingStyle) end

---@param _from number
---@param to number
---@param flags number
---@param switchType number
function StartPlayerSwitch(_from, to, flags, switchType) end

---@param player Player
---@param x number
---@param y number
---@param z number
---@param heading number
---@param teleportWithVehicle boolean
---@param findCollisionLand boolean
---@param p7 boolean
function StartPlayerTeleport(player, x, y, z, heading, teleportWithVehicle, findCollisionLand, p7) end

function StartPreloadedConversation() end

---@param mode number
function StartRecording(mode) end

---@param resourceName string
---@return boolean
function StartResource(resourceName) end

---@param ropeId number
function StartRopeUnwindingFront(ropeId) end

---@param ropeId number
function StartRopeWinding(ropeId) end

---@param size number
---@param arrayName string
---@return number
function StartSaveArray(size, arrayName) end

---@param size number
---@param arrayName string
---@return number
function StartSaveArrayWithSize(size, arrayName) end

---@param p1 number
---@param p2 boolean
---@return number
function StartSaveData(p1, p2) end
