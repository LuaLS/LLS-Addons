---@meta

---@param varName string
---@param value string
function SetConvarReplicated(varName, value) end

---@param varName string
---@param value string
function SetConvarServerInfo(varName, value) end

---@param enable boolean
function SetConversationAudioControlledByAnim(enable) end

---@param isPlaceHolder boolean
function SetConversationAudioPlaceholder(isPlaceHolder) end

---@param vehicle Vehicle
---@param toggle boolean
function SetConvertibleRoof(vehicle, toggle) end

---@param vehicle Vehicle
---@param bLatched boolean
function SetConvertibleRoofLatchState(vehicle, bLatched) end

---@param toggle boolean
function SetCreateRandomCops(toggle) end

---@param toggle boolean
function SetCreateRandomCopsNotOnScenarios(toggle) end

---@param toggle boolean
function SetCreateRandomCopsOnScenarios(toggle) end

---@param object Object
---@param toggle boolean
function SetCreateWeaponObjectLightSource(object, toggle) end

---@param toggle boolean
function SetCreditsActive(toggle) end

---@param intensity number
function SetCurrentIntensity(intensity) end

---@param ped Ped
---@param weaponHash string|Hash
---@return boolean
function SetCurrentPedVehicleWeapon(ped, weaponHash) end

---@param ped Ped
---@param weaponHash string|Hash
---@param bForceInHand boolean
function SetCurrentPedWeapon(ped, weaponHash, bForceInHand) end

---@param modifierName string
function SetCurrentPlayerTcmodifier(modifierName) end

---@param x number
---@param y number
---@return boolean
function SetCursorLocation(x, y) end

---@param style number
function SetCursorSprite(style) end

---@param hudColorId number
function SetCustomMpHudColor(hudColorId) end

---@param radioStation string
---@param trackListName string
---@param forceNow boolean
function SetCustomRadioTrackList(radioStation, trackListName, forceNow) end

---@param x number
---@param y number
---@param z number
---@param heading number
function SetCustomRespawnPosition(x, y, z, heading) end

---@param name string
function SetCutsceneAudioOverride(name) end

---@param p0 boolean
function SetCutsceneCanBeSkipped(p0) end

---@param cutsceneEntName string
---@param p1 number
---@param p2 number
function SetCutsceneEntityStreamingFlags(cutsceneEntName, p1, p2) end

---@param p0 boolean
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
function SetCutsceneFadeValues(p0, p1, p2, p3) end

---@param x number
---@param y number
---@param z number
---@param heading number
---@param p4 number
function SetCutsceneOrigin(x, y, z, heading, p4) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param p6 number
function SetCutsceneOriginAndOrientation(x1, y1, z1, x2, y2, z2, p6) end

---@param cutsceneEntName string
---@param componentId number
---@param drawableId number
---@param textureId number
---@param modelHash string|Hash
function SetCutscenePedComponentVariation(cutsceneEntName, componentId, drawableId, textureId, modelHash) end

---@param cutsceneEntName string
---@param ped Ped
---@param modelHash string|Hash
function SetCutscenePedComponentVariationFromPed(cutsceneEntName, ped, modelHash) end

---@param cutsceneEntName string
---@param componentId number
---@param drawableId number
---@param textureId number
---@param modelHash string|Hash
function SetCutscenePedPropVariation(cutsceneEntName, componentId, drawableId, textureId, modelHash) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
function SetCutsceneTriggerArea(p0, p1, p2, p3, p4, p5) end

---@param entity Entity
---@param vertex number
---@param value number
function SetDamping(entity, vertex, value) end

---@param enabled boolean
function SetDebugLinesAndSpheresDrawingActive(enabled) end

---@param ped Ped
---@param name string|Hash
function SetDecisionMaker(ped, name) end

---@param intensity number
function SetDeepOceanScaler(intensity) end

---@param plateIndex number
---@param pattern string
function SetDefaultVehicleNumberPlateTextPattern(plateIndex, pattern) end

---@param vehicle Vehicle
---@param deploy boolean
---@param p2 boolean
function SetDeployHeliStubWings(vehicle, deploy, p2) end

---@param object Object
---@param state number
function SetDesObjectState(object, state) end

---@param vehicle Vehicle
---@param angleRatio number
function SetDesiredVerticalFlightPhase(vehicle, angleRatio) end

---@param toggle boolean
function SetDirectorMode(toggle) end

function SetDirectorModeClearTriggeredFlag() end

---@param player Player
---@param toggle boolean
function SetDisableAmbientMeleeMove(player, toggle) end

---@param disableExtraTrickForces boolean
function SetDisableBmxExtraTrickForces(disableExtraTrickForces) end

---@param object Object
---@param toggle boolean
function SetDisableBreaking(object, toggle) end

function SetDisableDecalRenderingThisFrame() end

---@param vehicle Vehicle
---@param disableExplode boolean
function SetDisableExplodeFromBodyDamageOnCollision(vehicle, disableExplode) end

---@param plane number
---@param disable boolean
function SetDisableExplodeFromBodyDamageReceivedByAiVehicle(plane, disable) end

---@param object Object
---@param toggle boolean
function SetDisableFragDamage(object, toggle) end

---@param helicopter number
---@param disableExplode boolean
function SetDisableHeliExplodeFromBodyDamage(helicopter, disableExplode) end

---@param vehicle Vehicle
---@param toggle boolean
function SetDisableHoverModeFlight(vehicle, toggle) end

function SetDisablePetrolDecalsIgnitingThisFrame() end

---@param vehicle Vehicle
---@param toggle boolean
function SetDisablePretendOccupants(vehicle, toggle) end

---@param toggle boolean
function SetDisableRandomTrainsThisFrame(toggle) end

---@param vehicle Vehicle
---@param p1 boolean
function SetDisableSuperdummyMode(vehicle, p1) end

---@param vehicle Vehicle
---@param turretIdx number
function SetDisableTurretMovement(vehicle, turretIdx) end

---@param vehicle Vehicle
---@param turretIdx number
function SetDisableTurretMovementThisFrame(vehicle, turretIdx) end

---@param vehicle Vehicle
---@param toggle boolean
function SetDisableVehicleEngineFires(vehicle, toggle) end

---@param vehicle Vehicle
---@param direction boolean
function SetDisableVehicleFlightNozzlePosition(vehicle, direction) end

---@param vehicle Vehicle
---@param toggle boolean
function SetDisableVehiclePetrolTankDamage(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetDisableVehiclePetrolTankFires(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetDisableVehicleSirenSound(vehicle, toggle) end

---@param toggle boolean
function SetDisableVehicleUnk(toggle) end

---@param toggle boolean
function SetDisableVehicleUnk_2(toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetDisableVehicleWindowCollisions(vehicle, toggle) end

---@param appId string
function SetDiscordAppId(appId) end

---@param index number
---@param label string
---@param url string
function SetDiscordRichPresenceAction(index, label, url) end

---@param assetName string
function SetDiscordRichPresenceAsset(assetName) end

---@param assetName string
function SetDiscordRichPresenceAssetSmall(assetName) end

---@param text string
function SetDiscordRichPresenceAssetSmallText(text) end

---@param text string
function SetDiscordRichPresenceAssetText(text) end

---@param player Player
---@param toggle boolean
function SetDispatchCopsForPlayer(player, toggle) end

---@param p0 number
function SetDispatchIdealSpawnDistance(p0) end

---@param x number
---@param y number
---@param z number
function SetDispatchSpawnLocation(x, y, z) end

---@param p0 number
---@param p1 number
function SetDispatchTimeBetweenSpawnAttempts(p0, p1) end

---@param p0 number
---@param p1 number
function SetDispatchTimeBetweenSpawnAttemptsMultiplier(p0, p1) end

---@param toggle boolean
function SetDistantCarsEnabled(toggle) end

---@param toggle boolean
function SetDitchPoliceModels(toggle) end

---@param doorHash string|Hash
---@param state number
---@param requestDoor boolean
---@param forceUpdate boolean
function SetDoorAccelerationLimit(doorHash, state, requestDoor, forceUpdate) end

---@param doorHash string|Hash
---@param ajar number
---@param requestDoor boolean
---@param forceUpdate boolean
function SetDoorAjarAngle(doorHash, ajar, requestDoor, forceUpdate) end

---@param toggle boolean
function SetDrawMapVisible(toggle) end

---@param x number
---@param y number
---@param z number
---@param p3 number
function SetDrawOrigin(x, y, z, p3) end

---@param vehicle Vehicle
---@param toggle boolean
function SetDriftTyresEnabled(vehicle, toggle) end

---@param driver number
---@param cruiseSpeed number
function SetDriveTaskCruiseSpeed(driver, cruiseSpeed) end

---@param ped Ped
---@param drivingStyle number
function SetDriveTaskDrivingStyle(ped, drivingStyle) end

---@param p0 number
---@param p1 number
function SetDriveTaskMaxCruiseSpeed(p0, p1) end

---@param shootingPed number
---@param targetPed number
---@param targetVehicle number
---@param x number
---@param y number
---@param z number
function SetDrivebyTaskTarget(shootingPed, targetPed, targetVehicle, x, y, z) end

---@param driver number
---@param ability number
function SetDriverAbility(driver, ability) end

---@param driver number
---@param aggressiveness number
function SetDriverAggressiveness(driver, aggressiveness) end

---@param driver number
---@param modifier number
function SetDriverRacingModifier(driver, modifier) end

---@param duiObject number
---@param url string
function SetDuiUrl(duiObject, url) end

---@param probeLength number
function SetEmitterProbeLength(probeLength) end

---@param emitterName string
---@param radioStation string
function SetEmitterRadioStation(emitterName, radioStation) end

---@param entity Entity
---@param toggle boolean
---@param p2 number
function SetEnableArenaPropPhysics(entity, toggle, p2) end

---@param entity Entity
---@param toggle boolean
---@param p2 number
---@param ped Ped
function SetEnableArenaPropPhysicsOnPed(entity, toggle, p2, ped) end

---@param ped Ped
---@param toggle boolean
function SetEnableBoundAnkles(ped, toggle) end

---@param ped Ped
---@param toggle boolean
function SetEnableHandcuffs(ped, toggle) end

---@param ped Ped
---@param toggle boolean
function SetEnablePedEnveffScale(ped, toggle) end

---@param ped Ped
---@param toggle boolean
function SetEnableScuba(ped, toggle) end

---@param ped Ped
---@param toggle boolean
function SetEnableScubaGearLight(ped, toggle) end

---@param toggle boolean
function SetEnableVehicleSlipstreaming(toggle) end

---@param entity Entity
---@param alphaLevel number
---@param skin boolean
function SetEntityAlpha(entity, alphaLevel, skin) end

---@param entity Entity
---@param toggle boolean
function SetEntityAlwaysPrerender(entity, toggle) end

---@param entity Entity
---@param x number
---@param y number
---@param z number
function SetEntityAngularVelocity(entity, x, y, z) end

---@param entity Entity
---@param animDictionary string
---@param animName string
---@param time number
function SetEntityAnimCurrentTime(entity, animDictionary, animName, time) end

---@param entity Entity
---@param animDictionary string
---@param animName string
---@param speedMultiplier number
function SetEntityAnimSpeed(entity, animDictionary, animName, speedMultiplier) end

---@param entity Entity
---@param scriptHostObject boolean
---@param bGrabFromOtherScript boolean
function SetEntityAsMissionEntity(entity, scriptHostObject, bGrabFromOtherScript) end

---@param entity Entity
function SetEntityAsNoLongerNeeded(entity) end

---@param entity Entity
---@param toggle boolean
function SetEntityCanBeDamaged(entity, toggle) end

---@param entity Entity
---@param bCanBeDamaged boolean
---@param relGroup number
function SetEntityCanBeDamagedByRelationshipGroup(entity, bCanBeDamaged, relGroup) end

---@param entity Entity
---@param toggle boolean
function SetEntityCanBeTargetedWithoutLos(entity, toggle) end

---@param entity Entity
---@param toggle boolean
function SetEntityCleanupByEngine(entity, toggle) end

---@param entity Entity
---@param toggle boolean
---@param keepPhysics boolean
function SetEntityCollision(entity, toggle, keepPhysics) end

---@param entity Entity
---@param toggle boolean
---@param keepPhysics boolean
function SetEntityCollision_2(entity, toggle, keepPhysics) end

---@param entity Entity
---@param toggle boolean
---@param keepPhysics boolean
function SetEntityCompletelyDisableCollision(entity, toggle, keepPhysics) end

---@param entity Entity
---@param xPos number
---@param yPos number
---@param zPos number
---@param alive boolean
---@param deadFlag boolean
---@param ragdollFlag boolean
---@param clearArea boolean
function SetEntityCoords(entity, xPos, yPos, zPos, alive, deadFlag, ragdollFlag, clearArea) end

---@param entity Entity
---@param x number
---@param y number
---@param z number
---@param keepTasks boolean
---@param keepIK boolean
---@param doWarp boolean
function SetEntityCoordsNoOffset(entity, x, y, z, keepTasks, keepIK, doWarp) end

---@param entity Entity
---@param xPos number
---@param yPos number
---@param zPos number
---@param alive boolean
---@param deadFlag boolean
---@param ragdollFlag boolean
---@param clearArea boolean
function SetEntityCoordsWithoutPlantsReset(entity, xPos, yPos, zPos, alive, deadFlag, ragdollFlag, clearArea) end

---@param entity Entity
---@param xPos number
---@param yPos number
---@param zPos number
---@param alive boolean
---@param deadFlag boolean
---@param ragdollFlag boolean
---@param clearArea boolean
function SetEntityCoords_2(entity, xPos, yPos, zPos, alive, deadFlag, ragdollFlag, clearArea) end

---@param entity Entity
---@param p1 boolean
function SetEntityDecalsDisabled(entity, p1) end

---@param entity Entity
---@param radius number
function SetEntityDistanceCullingRadius(entity, radius) end

---@param entity Entity
---@param enabled boolean
function SetEntityDrawOutline(entity, enabled) end

---@param red number
---@param green number
---@param blue number
---@param alpha number
function SetEntityDrawOutlineColor(red, green, blue, alpha) end

---@param techniqueGroup string
function SetEntityDrawOutlineRenderTechnique(techniqueGroup) end

---@param shader number
function SetEntityDrawOutlineShader(shader) end

---@param entity Entity
---@param toggle boolean
function SetEntityDynamic(entity, toggle) end

---@param speakerConversationIndex number
---@param entity Entity
function SetEntityForNullConvPed(speakerConversationIndex, entity) end

---@param entity Entity
---@param toggle boolean
function SetEntityHasGravity(entity, toggle) end

---@param entity Entity
---@param heading number
function SetEntityHeading(entity, heading) end

---@param entity Entity
---@param health number
function SetEntityHealth(entity, health) end
