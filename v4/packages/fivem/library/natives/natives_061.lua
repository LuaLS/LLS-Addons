---@meta

---@param token number
---@return boolean
function ScProfanityGetCheckIsPending(token) end

---@param token number
---@return boolean
function ScProfanityGetCheckIsValid(token) end

---@param token number
---@return boolean
function ScProfanityGetStringPassed(token) end

---@param token number
---@return number
function ScProfanityGetStringStatus(token) end

---@param _string string
---@param token? number
---@return boolean
---@return number
function ScStartCheckStringTask(_string, token) end

---@param value boolean
function ScaleformMovieMethodAddParamBool(value) end

---@param value number
function ScaleformMovieMethodAddParamFloat(value) end

---@param value number
function ScaleformMovieMethodAddParamInt(value) end

---@param value number
function ScaleformMovieMethodAddParamIntString(value) end

---@param value number
function ScaleformMovieMethodAddParamLatestBriefString(value) end

---@param _string string
function ScaleformMovieMethodAddParamLiteralString(_string) end

---@param _string string
function ScaleformMovieMethodAddParamPlayerNameString(_string) end

---@param _string string
function ScaleformMovieMethodAddParamTextureNameString(_string) end

---@param _string string
function ScaleformMovieMethodAddParamTextureNameString_2(_string) end

---@param rootPath string
---@param callback function
function ScanResourceRoot(rootPath, callback) end

---@param resourceName string
function ScheduleResourceTick(resourceName) end

---@param horizontalAlign number
---@param verticalAlign number
function ScreenDrawPositionBegin(horizontalAlign, verticalAlign) end

function ScreenDrawPositionEnd() end

---@param x number
---@param y number
---@param w number
---@param h number
function ScreenDrawPositionRatio(x, y, w, h) end

---@param toggle boolean
function ScriptIsMovingMobilePhoneOffscreen(toggle) end

---@param override boolean
---@param windElevationHashName string|Hash
function ScriptOverridesWindElevation(override, windElevationHashName) end

---@param player Player
---@return boolean
---@return number
---@return number
function ScriptRaceGetPlayerSplitTime(player) end

---@param numCheckpoints number
---@param numLaps number
---@param numPlayers number
---@param localPlayer number
function ScriptRaceInit(numCheckpoints, numLaps, numPlayers, localPlayer) end

---@param ped Ped
---@param checkpoint number
---@param lap number
---@param time number
function ScriptRacePlayerHitCheckpoint(ped, checkpoint, lap, time) end

function ScriptRaceShutdown() end

---@return number
function ScriptThreadIteratorGetNextThreadId() end

function ScriptThreadIteratorReset() end

---@return number
function SeethroughGetMaxThickness() end

function SeethroughReset() end

---@param red number
---@param green number
---@param blue number
function SeethroughSetColorNear(red, green, blue) end

---@param distance number
function SeethroughSetFadeEndDistance(distance) end

---@param distance number
function SeethroughSetFadeStartDistance(distance) end

---@param index number
---@param heatScale number
function SeethroughSetHeatscale(index, heatScale) end

---@param intensity number
function SeethroughSetHiLightIntensity(intensity) end

---@param noise number
function SeethroughSetHiLightNoise(noise) end

---@param thickness number
function SeethroughSetMaxThickness(thickness) end

---@param amount number
function SeethroughSetNoiseAmountMax(amount) end

---@param amount number
function SeethroughSetNoiseAmountMin(amount) end

---@param hitFlags number
---@param precise boolean
---@return number
function SelectEntityAtCursor(hitFlags, precise) end

---@param fracX number
---@param fracY number
---@param hitFlags number
---@param precise boolean
---@return number
function SelectEntityAtPos(fracX, fracY, hitFlags, precise) end

---@param duiObject number
---@param jsonString string
function SendDuiMessage(duiObject, jsonString) end

---@param duiObject number
---@param button string
function SendDuiMouseDown(duiObject, button) end

---@param duiObject number
---@param x number
---@param y number
function SendDuiMouseMove(duiObject, x, y) end

---@param duiObject number
---@param button string
function SendDuiMouseUp(duiObject, button) end

---@param duiObject number
---@param deltaY number
---@param deltaX number
function SendDuiMouseWheel(duiObject, deltaY, deltaX) end

---@param jsonString string
---@return boolean
function SendLoadingScreenMessage(jsonString) end

---@param jsonString string
---@return boolean
function SendNuiMessage(jsonString) end

---@param value number
---@param maxValue number
function SetAbilityBarValue(value, maxValue) end

---@param visible boolean
function SetAbilityBarVisibilityInMultiplayer(visible) end

---@param achievement number
---@param progress number
---@return boolean
function SetAchievementProgress(achievement, progress) end

---@param achievement number
---@param progress number
---@return boolean
function SetAchievementProgression(achievement, progress) end

---@param object Object
---@param toggle boolean
function SetActivateObjectPhysicsAsSoonAsItIsUnfrozen(object, toggle) end

---@param toggle boolean
function SetAggressiveHorns(toggle) end

---@param ped Ped
---@param range number
function SetAiBlipMaxDistance(ped, range) end

---@param ped Ped
---@param gangId number
function SetAiBlipType(ped, gangId) end

---@param _type number
function SetAiGlobalPathNodesType(_type) end

---@param modifier number
function SetAiMeleeWeaponDamageModifier(modifier) end

---@param value number
function SetAiWeaponDamageModifier(value) end

---@param value number
function SetAimCooldown(value) end

---@param player Player
---@param multiplier number
function SetAirDragMultiplierForPlayersVehicle(player, multiplier) end

---@param aircraft number
---@param bombCount number
function SetAircraftBombCount(aircraft, bombCount) end

---@param aircraft number
---@param count number
function SetAircraftCountermeasureCount(aircraft, count) end

---@param active boolean
function SetAllLowPriorityVehicleGeneratorsActive(active) end

---@param toggle boolean
function SetAllPathsCacheBoundingstruct(toggle) end

---@param player Player
---@param toggle boolean
function SetAllRandomPedsFlee(player, toggle) end

---@param player Player
function SetAllRandomPedsFleeThisFrame(player) end

function SetAllVehicleGeneratorsActive() end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param p6 boolean
---@param p7 boolean
function SetAllVehicleGeneratorsActiveInArea(x1, y1, z1, x2, y2, z2, p6, p7) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
---@return number
function SetAllVehiclesSpawn(p0, p1, p2, p3) end

---@param toggle boolean
function SetAllowAbilityBarInMultiplayer(toggle) end

---@param allow boolean
function SetAllowCommaOnTextInput(allow) end

---@param multiplier number
function SetAmbientPedRangeMultiplierThisFrame(multiplier) end

---@param p0 boolean
function SetAmbientPedsDropMoney(p0) end

---@param range number
function SetAmbientVehicleRangeMultiplierThisFrame(range) end

---@param ped Ped
---@param voiceName string
function SetAmbientVoiceName(ped, voiceName) end

---@param ped Ped
---@param hash string|Hash
function SetAmbientVoiceNameHash(ped, hash) end

---@param zoneListName string
---@param enabled boolean
---@param forceUpdate boolean
function SetAmbientZoneListState(zoneListName, enabled, forceUpdate) end

---@param ambientZone string
---@param enabled boolean
---@param forceUpdate boolean
function SetAmbientZoneListStatePersistent(ambientZone, enabled, forceUpdate) end

---@param zoneName string
---@param enabled boolean
---@param forceUpdate boolean
function SetAmbientZoneState(zoneName, enabled, forceUpdate) end

---@param zoneName string
---@param enabled boolean
---@param forceUpdate boolean
function SetAmbientZoneStatePersistent(zoneName, enabled, forceUpdate) end

---@param ped Ped
---@param weaponHash string|Hash
---@param ammo number
---@return boolean
function SetAmmoInClip(ped, weaponHash, ammo) end

---@param vehicle Vehicle
---@param seat number
---@param ammo number
---@return boolean
function SetAmmoInVehicleWeaponClip(vehicle, seat, ammo) end

---@param p0 number
---@param p1 boolean
---@param p2 number
---@param p3 boolean
function SetAnimLooped(p0, p1, p2, p3) end

---@param entity Entity
---@param p1 number
---@param p2 number
---@param p3 boolean
function SetAnimPhase(entity, p1, p2, p3) end

---@param entity Entity
---@param p1 number
---@param p2 number
---@param p3 boolean
function SetAnimPlaybackTime(entity, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 boolean
function SetAnimRate(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 boolean
function SetAnimWeight(p0, p1, p2, p3, p4) end

---@param animal number
---@param mood number
function SetAnimalMood(animal, mood) end

---@param player Player
function SetAreasGeneratorOrientation(player) end

---@param state boolean
function SetArtificialLightsState(state) end

---@param toggle boolean
function SetArtificialLightsStateAffectsVehicles(toggle) end

---@param flagName string
---@param toggle boolean
function SetAudioFlag(flagName, toggle) end

---@param scene string
---@param variableName string
---@param value number
function SetAudioSceneVariable(scene, variableName, value) end

---@param timeMs number
function SetAudioScriptCleanupTime(timeMs) end

---@param mode number
function SetAudioSpecialEffectMode(mode) end

---@param submixId number
---@param effectSlot number
---@param paramIndex number
---@param paramValue number
function SetAudioSubmixEffectParamFloat(submixId, effectSlot, paramIndex, paramValue) end

---@param submixId number
---@param effectSlot number
---@param paramIndex number
---@param paramValue number
function SetAudioSubmixEffectParamInt(submixId, effectSlot, paramIndex, paramValue) end

---@param submixId number
---@param effectSlot number
function SetAudioSubmixEffectRadioFx(submixId, effectSlot) end

---@param submixId number
---@param outputSlot number
---@param frontLeftVolume number
---@param frontRightVolume number
---@param rearLeftVolume number
---@param rearRightVolume number
---@param channel5Volume number
---@param channel6Volume number
function SetAudioSubmixOutputVolumes(submixId, outputSlot, frontLeftVolume, frontRightVolume, rearLeftVolume, rearRightVolume, channel5Volume, channel6Volume) end

---@param vehicle Vehicle
---@param priority number
function SetAudioVehiclePriority(vehicle, priority) end

---@param player Player
---@param toggle boolean
function SetAutoGiveParachuteWhenEnterPlane(player, toggle) end

---@param player Player
---@param toggle boolean
function SetAutoGiveScubaGearWhenExitVehicle(player, toggle) end

---@param toggle boolean
function SetBackfaceculling(toggle) end

---@param contentId string
---@param contentTypeName string
---@return boolean
function SetBalanceAddMachine(contentId, contentTypeName) end

---@param dataCount number
---@param contentTypeName string
---@return boolean
---@return number
function SetBalanceAddMachines(dataCount, contentTypeName) end

---@param player Player
function SetBeastModeActive(player) end

---@param toggleBigMap boolean
---@param showFullMap boolean
function SetBigmapActive(toggleBigMap, showFullMap) end

---@param vehicle Vehicle
---@param x number
---@param y number
function SetBikeLeanAngle(vehicle, x, y) end

---@param vehicle Vehicle
---@param x number
---@param y number
function SetBikeOnStand(vehicle, x, y) end

---@param name string
---@return number
function SetBinkMovie(name) end

---@param binkMovie number
---@param progress number
function SetBinkMovieProgress(binkMovie, progress) end

---@param name string
---@return number
function SetBinkMovieRequested(name) end

---@param binkMovie number
---@param progress number
function SetBinkMovieTime(binkMovie, progress) end

---@param binkMovie number
---@param value number
function SetBinkMovieUnk(binkMovie, value) end

---@param binkMovie number
---@param p1 boolean
function SetBinkMovieUnk_2(binkMovie, p1) end

---@param binkMovie number
---@param value number
function SetBinkMovieVolume(binkMovie, value) end

---@param binkMovie number
---@param shouldSkip boolean
function SetBinkShouldSkip(binkMovie, shouldSkip) end

---@param offset number
---@return number
function SetBit(offset) end

---@param rangeStart number
---@param rangeEnd number
---@param p3 number
---@return number
function SetBitsInRange(rangeStart, rangeEnd, p3) end

---@param state boolean
function SetBlackout(state) end

---@param blip Blip
---@param alpha number
function SetBlipAlpha(blip, alpha) end

---@param blip Blip
---@param toggle boolean
function SetBlipAsFriendly(blip, toggle) end

---@param blip Blip
---@param toggle boolean
function SetBlipAsMissionCreatorBlip(blip, toggle) end

---@param blip Blip
---@param toggle boolean
function SetBlipAsShortRange(blip, toggle) end

---@param blip Blip
---@param toggle boolean
function SetBlipBright(blip, toggle) end

---@param blip Blip
---@param index number
function SetBlipCategory(blip, index) end

---@param blip Blip
---@param toggle boolean
function SetBlipChecked(blip, toggle) end

---@param blip Blip
---@param color number
function SetBlipColour(blip, color) end
