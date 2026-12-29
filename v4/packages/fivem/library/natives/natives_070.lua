---@meta

---@param fadeTime number
function SetRadioFrontendFadeTime(fadeTime) end

function SetRadioRetuneDown() end

function SetRadioRetuneUp() end

---@param radioStationName string
---@param toggle boolean
function SetRadioStationDisabled(radioStationName, toggle) end

---@param radioStation string
---@param toggle boolean
function SetRadioStationIsVisible(radioStation, toggle) end

---@param radioStation string
---@param toggle boolean
function SetRadioStationMusicOnly(radioStation, toggle) end

---@param radioStation number
function SetRadioToStationIndex(radioStation) end

---@param stationName string
function SetRadioToStationName(stationName) end

---@param radioStation string
---@param radioTrack string
function SetRadioTrack(radioStation, radioTrack) end

---@param radioStationName string
---@param mixName string
---@param p2 number
function SetRadioTrackMix(radioStationName, mixName, p2) end

---@param blip Blip
---@param toggle boolean
function SetRadiusBlipEdge(blip, toggle) end

---@param ped Ped
---@param flags number
function SetRagdollBlockingFlags(ped, flags) end

---@param level number
function SetRainFxIntensity(level) end

---@param level number
function SetRainLevel(level) end

---@param vehicle Vehicle
---@param toggle boolean
function SetRampVehicleReceivesRampDamage(vehicle, toggle) end

---@param toggle boolean
function SetRandomBoats(toggle) end

---@param toggle boolean
function SetRandomBoatsInMp(toggle) end

---@param toggle boolean
function SetRandomEventFlag(toggle) end

---@param seed number
function SetRandomSeed(seed) end

---@param toggle boolean
function SetRandomTrains(toggle) end

---@param multiplier number
function SetRandomVehicleDensityMultiplierThisFrame(multiplier) end

function SetRandomWeatherType() end

---@param state boolean
function SetReactionToVehicleSirenDisabled(state) end

---@param state boolean
function SetReactionToVehicleWithSirenDisabled(state) end

---@param vehicle Vehicle
---@param enable boolean
function SetReduceDriftVehicleSuspension(vehicle, enable) end

---@param toggle boolean
function SetReducePedModelBudget(toggle) end

---@param toggle boolean
function SetReduceVehicleModelBudget(toggle) end

---@param relationship number
---@param group1 string|Hash
---@param group2 string|Hash
function SetRelationshipBetweenGroups(relationship, group1, group2) end

---@param group string|Hash
---@param p1 boolean
function SetRelationshipGroupDontAffectWantedLevel(group, p1) end

---@param player Player
---@param p1 boolean
function SetRelationshipToPlayer(player, p1) end

---@param toggle boolean
function SetRenderHdOnly(toggle) end

---@param train number
---@param toggle boolean
function SetRenderTrainAsDerailed(train, toggle) end

---@param key string
---@param value string
function SetResourceKvp(key, value) end

---@param key string
---@param value number
function SetResourceKvpFloat(key, value) end

---@param key string
---@param value number
function SetResourceKvpFloatNoSync(key, value) end

---@param key string
---@param value number
function SetResourceKvpInt(key, value) end

---@param key string
---@param value number
function SetResourceKvpIntNoSync(key, value) end

---@param key string
---@param value string
function SetResourceKvpNoSync(key, value) end

---@param x number
---@param y number
---@param z number
---@param heading number
function SetRestartCustomPosition(x, y, z, heading) end

---@param presenceState string
function SetRichPresence(presenceState) end

---@param toggle boolean
function SetRiotModeEnabled(toggle) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
function SetRoadsBackToOriginal(p0, p1, p2, p3, p4, p5) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param width number
function SetRoadsBackToOriginalInAngledArea(x1, y1, z1, x2, y2, z2, width) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param width number
---@param unknown1 boolean
---@param unknown2 boolean
---@param unknown3 boolean
function SetRoadsInAngledArea(x1, y1, z1, x2, y2, z2, width, unknown1, unknown2, unknown3) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param nodeEnabled boolean
---@param unknown2 boolean
function SetRoadsInArea(x1, y1, z1, x2, y2, z2, nodeEnabled, unknown2) end

---@param rope number
---@param lengthChangeRate number
function SetRopeLengthChangeRate(rope, lengthChangeRate) end

---@param shouldCreate boolean
function SetRopesCreateNetworkWorldState(shouldCreate) end

---@param bucketId number
---@param mode string
function SetRoutingBucketEntityLockdownMode(bucketId, mode) end

---@param bucketId number
---@param mode boolean
function SetRoutingBucketPopulationEnabled(bucketId, mode) end

---@param player Player
---@param multiplier number
function SetRunSprintMultiplierForPlayer(player, multiplier) end

---@param tex number
---@param buffer string
---@param length number
---@return boolean
function SetRuntimeTextureArgbData(tex, buffer, length) end

---@param tex number
---@param fileName string
---@return boolean
function SetRuntimeTextureImage(tex, fileName) end

---@param tex number
---@param x number
---@param y number
---@param r number
---@param g number
---@param b number
---@param a number
function SetRuntimeTexturePixel(tex, x, y, r, g, b, a) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
function SetSaveHouse(p0, p1, p2) end

---@param ignoreVehicle boolean
function SetSaveMenuActive(ignoreVehicle) end

---@param transactionId number
function SetSaveMigrationTransactionId(transactionId) end

---@param scaleformHandle number
---@param toggle boolean
function SetScaleformFitRendertarget(scaleformHandle, toggle) end

---@param scaleformHandle number
function SetScaleformMovieAsNoLongerNeeded(scaleformHandle) end

---@param scaleformMovieId number
---@param useLargeRT boolean
function SetScaleformMovieToUseLargeRt(scaleformMovieId, useLargeRT) end

---@param scaleformHandle number
---@param toggle boolean
function SetScaleformMovieToUseSuperLargeRt(scaleformHandle, toggle) end

---@param scaleform number
---@param toggle boolean
function SetScaleformMovieToUseSystemTime(scaleform, toggle) end

---@param scenarioGroup string
---@param p1 boolean
function SetScenarioGroupEnabled(scenarioGroup, p1) end

---@param interiorMult number
---@param exteriorMult number
function SetScenarioPedDensityMultiplierThisFrame(interiorMult, exteriorMult) end

---@param x number
---@param y number
---@param z number
---@param range number
---@param p4 number
function SetScenarioPedsSpawnInSphereArea(x, y, z, range, p4) end

---@param value boolean
function SetScenarioPedsToBeReturnedByNextCommand(value) end

---@param scenarioType string
---@param toggle boolean
function SetScenarioTypeEnabled(scenarioType, toggle) end

---@param horizontalAlign number
---@param verticalAlign number
function SetScreenDrawPosition(horizontalAlign, verticalAlign) end

---@param scriptName string
function SetScriptAsNoLongerNeeded(scriptName) end

---@param horizontalAlign number
---@param verticalAlign number
function SetScriptGfxAlign(horizontalAlign, verticalAlign) end

---@param x number
---@param y number
---@param w number
---@param h number
function SetScriptGfxAlignParams(x, y, w, h) end

---@param flag boolean
function SetScriptGfxDrawBehindPausemenu(flag) end

---@param order number
function SetScriptGfxDrawOrder(order) end

---@param doorHash string|Hash
---@param toggle boolean
function SetScriptUpdateDoorAudio(doorHash, toggle) end

---@param r number
---@param g number
---@param b number
---@param a number
function SetScriptVariableHudColour(r, g, b, a) end

---@param r number
---@param g number
---@param b number
---@param a number
function SetScriptVariable_2HudColour(r, g, b, a) end

---@param vehicleGenerator number
---@param enabled boolean
function SetScriptVehicleGenerator(vehicleGenerator, enabled) end

---@param scriptHash string|Hash
function SetScriptWithNameHashAsNoLongerNeeded(scriptHash) end

---@param ped Ped
---@param p1 number
function SetScriptedAnimSeatOffset(ped, p1) end

---@param x number
---@param y number
---@param z number
function SetScriptedConversionCoordThisFrame(x, y, z) end

---@param toggle boolean
function SetSeethrough(toggle) end

---@param taskSequenceId number
---@param _repeat boolean
function SetSequenceToRepeat(taskSequenceId, _repeat) end

---@param cash number
---@param bank number
function SetSingleplayerHudCash(cash, bank) end

---@param vehicle Vehicle
---@param toggle boolean
function SetSirenKeepOn(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetSirenWithNoDriver(vehicle, toggle) end

---@param name string
---@param path string
---@param data string
function SetSnakeoilForEntry(name, path, data) end

---@param level number
function SetSnowLevel(level) end

---@param name string
function SetSocialClubTour(name) end

---@param range number
function SetSomeVehicleDensityMultiplierThisFrame(range) end

---@param toggle boolean
function SetSomethingMultiplierThisFrame(toggle) end

---@param player Player
---@param p1 number
function SetSpecialAbility(player, p1) end

---@param multiplier number
function SetSpecialAbilityMultiplier(multiplier) end

---@param vehicle Vehicle
---@param toggle boolean
function SetSpecialFlightModeAllowed(vehicle, toggle) end

---@param vehicle Vehicle
---@param ratio number
function SetSpecialFlightModeRatio(vehicle, ratio) end

---@param vehicle Vehicle
---@param state number
function SetSpecialFlightModeTargetRatio(vehicle, state) end

---@param vehicle Vehicle
---@param ratio number
function SetSpecialflightWingRatio(vehicle, ratio) end

---@param p0 number
function SetSrlTime(p0) end

---@param bagName string
---@param keyName string
---@param valueData string
---@param valueLength number
---@param replicated boolean
function SetStateBagValue(bagName, keyName, valueData, valueLength, replicated) end

---@param _type string|Hash
---@param x number
---@param y number
---@param z number
---@param locked boolean
---@param heading number
---@param p6 boolean
function SetStateOfClosestDoorOfType(_type, x, y, z, locked, heading, p6) end

---@param object Object
---@param state number
function SetStateOfRayfireMapObject(object, state) end

---@param emitterName string
---@param toggle boolean
function SetStaticEmitterEnabled(emitterName, toggle) end

---@param toggle boolean
function SetStoreEnabled(toggle) end

---@param scriptHash string|Hash
function SetStreamedScriptAsNoLongerNeeded(scriptHash) end

---@param textureDict string
function SetStreamedTextureDictAsNoLongerNeeded(textureDict) end

---@param toggle boolean
function SetStreaming(toggle) end

---@param toggle boolean
function SetStuntJumpsCanTrigger(toggle) end

---@param vehicle Vehicle
---@param toggle boolean
---@param depth1 number
---@param depth2 number
---@param depth3 number
function SetSubmarineCrushDepths(vehicle, toggle, depth1, depth2, depth3) end

---@param player Player
function SetSuperJumpThisFrame(player) end

---@param player Player
---@param multiplier number
function SetSwimMultiplierForPlayer(player, multiplier) end

---@param audioName string
---@param entity Entity
function SetSynchronizedAudioEventPositionThisFrame(audioName, entity) end

---@param sceneID number
---@param toggle boolean
function SetSynchronizedSceneHoldLastFrame(sceneID, toggle) end

---@param sceneID number
---@param toggle boolean
function SetSynchronizedSceneLooped(sceneID, toggle) end

---@param sceneID number
---@param toggle boolean
function SetSynchronizedSceneOcclusionPortal(sceneID, toggle) end

---@param sceneID number
---@param x number
---@param y number
---@param z number
---@param roll number
---@param pitch number
---@param yaw number
---@param p7 boolean
function SetSynchronizedSceneOrigin(sceneID, x, y, z, roll, pitch, yaw, p7) end

---@param sceneID number
---@param phase number
function SetSynchronizedScenePhase(sceneID, phase) end

---@param sceneID number
---@param rate number
function SetSynchronizedSceneRate(sceneID, rate) end

---@param hash string|Hash
---@return boolean
function SetTableGamesCameraThisUpdate(hash) end

---@param ped Ped
---@param signalName string
---@param value boolean
function SetTaskMoveNetworkSignalBool(ped, signalName, value) end

---@param ped Ped
---@param signalName string
---@param value number
function SetTaskMoveNetworkSignalFloat(ped, signalName, value) end

---@param ped Ped
---@param signalName string
---@param value number
function SetTaskMoveNetworkSignalFloat_2(ped, signalName, value) end

---@param ped Ped
---@param signalName string
---@param value boolean
function SetTaskPropertyBool(ped, signalName, value) end

---@param ped Ped
---@param signalName string
---@param value number
function SetTaskPropertyFloat(ped, signalName, value) end

---@param ped Ped
---@param flag number
---@param _set boolean
function SetTaskVehicleChaseBehaviorFlag(ped, flag, _set) end

---@param ped Ped
---@param distance number
function SetTaskVehicleChaseIdealPursuitDistance(ped, distance) end

---@param plane number
---@param height number
function SetTaskVehicleGotoPlaneMinHeightAboveTerrain(plane, height) end

---@param vehicle Vehicle
---@param state boolean
function SetTaxiLights(vehicle, state) end

---@param object Object
---@param p1 number
---@param p2 boolean
function SetTeamPickupObject(object, p1, p2) end

---@param align boolean
function SetTextCentre(align) end

---@param enabled boolean
---@return boolean
function SetTextChatEnabled(enabled) end
