---@meta

---@param ped Ped
---@return boolean
function IsPedRingtonePlaying(ped) end

---@param ped Ped
---@return boolean
function IsPedRunning(ped) end

---@param ped Ped
---@return boolean
function IsPedRunningArrestTask(ped) end

---@param ped Ped
---@return boolean
function IsPedRunningMeleeTask(ped) end

---@param ped Ped
---@return boolean
function IsPedRunningMobilePhoneTask(ped) end

---@param ped Ped
---@return boolean
function IsPedRunningRagdollTask(ped) end

---@param ped Ped
---@return boolean
function IsPedShaderEffectValid(ped) end

---@param ped Ped
---@return boolean
function IsPedSheltered(ped) end

---@param ped Ped
---@return boolean
function IsPedShooting(ped) end

---@param ped Ped
---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param p7 boolean
---@param p8 boolean
---@return boolean
function IsPedShootingInArea(ped, x1, y1, z1, x2, y2, z2, p7, p8) end

---@param ped Ped
---@return boolean
function IsPedSittingInAnyVehicle(ped) end

---@param ped Ped
---@param vehicle Vehicle
---@return boolean
function IsPedSittingInVehicle(ped, vehicle) end

---@param ped Ped
---@return boolean
function IsPedSprinting(ped) end

---@param ped Ped
---@return boolean
function IsPedStandingInCover(ped) end

---@param ped Ped
---@return boolean
function IsPedStill(ped) end

---@param ped Ped
---@return boolean
function IsPedStopped(ped) end

---@param ped Ped
---@return boolean
function IsPedStrafing(ped) end

---@param Ped number
---@return boolean
function IsPedSwappingWeapon(Ped) end

---@param ped Ped
---@return boolean
function IsPedSwimming(ped) end

---@param ped Ped
---@return boolean
function IsPedSwimmingUnderWater(ped) end

---@param ped Ped
---@return boolean
function IsPedTakingOffHelmet(ped) end

---@param ped Ped
---@return boolean
function IsPedTracked(ped) end

---@param ped Ped
---@return boolean
function IsPedTryingToEnterALockedVehicle(ped) end

---@param ped Ped
---@return boolean
function IsPedUsingActionMode(ped) end

---@param ped Ped
---@return boolean
function IsPedUsingAnyScenario(ped) end

---@param ped Ped
---@param scenario string
---@return boolean
function IsPedUsingScenario(ped, scenario) end

---@param ped Ped
---@return boolean
function IsPedVaulting(ped) end

---@param ped Ped
---@return boolean
function IsPedWalking(ped) end

---@param ped Ped
---@param weaponHash string|Hash
---@param componentHash string|Hash
---@return boolean
function IsPedWeaponComponentActive(ped, weaponHash, componentHash) end

---@param ped Ped
---@return boolean
function IsPedWeaponReadyToShoot(ped) end

---@param ped Ped
---@return boolean
function IsPedWearingHelmet(ped) end

---@return boolean
function IsPedheadshotImgUploadAvailable() end

---@param id number
---@return boolean
function IsPedheadshotReady(id) end

---@param id number
---@return boolean
function IsPedheadshotValid(id) end

---@param object Object
---@return boolean
function IsPickupWeaponObjectValid(object) end

---@param pickupHash string|Hash
---@param x number
---@param y number
---@param z number
---@param radius number
---@return boolean
function IsPickupWithinRadius(pickupHash, x, y, z, radius) end

---@param plane number
---@return boolean
function IsPlaneLandingGearIntact(plane) end

---@param vehicle Vehicle
---@return boolean
function IsPlaybackGoingOnForVehicle(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsPlaybackUsingAiGoingOnForVehicle(vehicle) end

---@param playerSrc string
---@param object string
---@return boolean
function IsPlayerAceAllowed(playerSrc, object) end

---@return boolean
function IsPlayerBanned() end

---@param player Player
---@return boolean
function IsPlayerBattleAware(player) end

---@param player Player
---@param atArresting boolean
---@return boolean
function IsPlayerBeingArrested(player, atArresting) end

---@param player Player
---@return boolean
function IsPlayerBluetoothEnable(player) end

---@return boolean
function IsPlayerCamControlDisabled() end

---@param player Player
---@return boolean
function IsPlayerClimbing(player) end

---@param playerSrc string
---@return boolean
function IsPlayerCommerceInfoLoaded(playerSrc) end

---@param playerSrc string
---@return boolean
function IsPlayerCommerceInfoLoadedExt(playerSrc) end

---@param player Player
---@return boolean
function IsPlayerControlOn(player) end

---@param player Player
---@return boolean
function IsPlayerDead(player) end

---@param player Player
---@param _type number
---@return boolean
function IsPlayerDrivingDangerously(player, _type) end

---@param garageHash string|Hash
---@param player Player
---@param p2 number
---@param p3 number
---@return boolean
function IsPlayerEntirelyInsideGarage(garageHash, player, p2, p3) end

---@param playerSrc string
---@return boolean
function IsPlayerEvadingWantedLevel(playerSrc) end

---@param player Player
---@return boolean
function IsPlayerFreeAiming(player) end

---@param player Player
---@param entity Entity
---@return boolean
function IsPlayerFreeAimingAtEntity(player, entity) end

---@param player Player
---@return boolean
function IsPlayerFreeForAmbientTask(player) end

---@param player Player
---@return boolean
function IsPlayerInCutscene(player) end

---@param playerSrc string
---@return boolean
function IsPlayerInFreeCamMode(playerSrc) end

---@return boolean
function IsPlayerLoggingInNp() end

---@return boolean
function IsPlayerOnline() end

---@param garageHash string|Hash
---@param player Player
---@param p2 number
---@return boolean
function IsPlayerPartiallyInsideGarage(garageHash, player, p2) end

---@param player Player
---@return boolean
function IsPlayerPlaying(player) end

---@param player Player
---@return boolean
function IsPlayerPressingHorn(player) end

---@param player Player
---@return boolean
function IsPlayerReadyForCutscene(player) end

---@param player Player
---@return boolean
function IsPlayerRidingTrain(player) end

---@param player Player
---@return boolean
function IsPlayerScriptControlOn(player) end

---@return boolean
function IsPlayerSwitchInProgress() end

---@param player Player
---@return boolean
function IsPlayerTargettingAnything(player) end

---@param player Player
---@param entity Entity
---@return boolean
function IsPlayerTargettingEntity(player, entity) end

---@return boolean
function IsPlayerTeleportActive() end

---@param playerSrc string
---@return boolean
function IsPlayerUsingSuperJump(playerSrc) end

---@return boolean
function IsPlayerVehRadioEnable() end

---@return boolean
function IsPlayerVehicleRadioEnabled() end

---@param player Player
---@param wantedLevel number
---@return boolean
function IsPlayerWantedLevelGreater(player, wantedLevel) end

---@param ped Ped
---@return boolean
function IsPlayingPhoneGestureAnim(ped) end

---@param tvChannel number
---@param p1 number
---@return boolean
function IsPlaylistUnk(tvChannel, p1) end

---@param xPos number
---@param yPos number
---@param zPos number
---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param width number
---@param p10 boolean
---@param includez boolean
---@return boolean
function IsPointInAngledArea(xPos, yPos, zPos, x1, y1, z1, x2, y2, z2, width, p10, includez) end

---@param colShapeId number
---@param x number
---@param y number
---@param z number
---@return boolean
function IsPointInsideColshape(colShapeId, x, y, z) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@return boolean
function IsPointObscuredByAMissionEntity(p0, p1, p2, p3, p4, p5, p6) end

---@param x number
---@param y number
---@param z number
---@param vehicle Vehicle
---@return boolean
function IsPointOnRoad(x, y, z, vehicle) end

---@param id number
---@return boolean
function IsPopMultiplierAreaUnk(id) end

---@param x number
---@param y number
---@param z number
---@param range number
---@param p4 boolean
---@param checkVehicles boolean
---@param checkPeds boolean
---@param p7 boolean
---@param p8 boolean
---@param ignoreEntity number
---@param p10 boolean
---@return boolean
function IsPositionOccupied(x, y, z, range, p4, checkVehicles, checkPeds, p7, p8, ignoreEntity, p10) end

---@param weatherType string
---@return boolean
function IsPrevWeatherType(weatherType) end

---@param principal string
---@param object string
---@return boolean
function IsPrincipalAceAllowed(principal, object) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param ownedByPlayer boolean
---@return boolean
function IsProjectileInArea(x1, y1, z1, x2, y2, z2, ownedByPlayer) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param width number
---@param p7 number
---@param weaponHash string|Hash
---@param ownedByPlayer boolean
---@return boolean
function IsProjectileTypeInAngledArea(x1, y1, z1, x2, y2, z2, width, p7, weaponHash, ownedByPlayer) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param _type number
---@param ownedByPlayer boolean
---@return boolean
function IsProjectileTypeInArea(x1, y1, z1, x2, y2, z2, _type, ownedByPlayer) end

---@param x number
---@param y number
---@param z number
---@param projHash string|Hash
---@param radius number
---@param ownedByPlayer boolean
---@return boolean
function IsProjectileTypeInRadius(x, y, z, projHash, radius, ownedByPlayer) end

---@param x number
---@param y number
---@param z number
---@param projHash string|Hash
---@param radius number
---@param ownedByPlayer boolean
---@return boolean
function IsProjectileTypeWithinDistance(x, y, z, projHash, radius, ownedByPlayer) end

---@return boolean
function IsPs3Version() end

---@return boolean
function IsRadarEnabled() end

---@return boolean
function IsRadarHidden() end

---@return boolean
function IsRadarPreferenceSwitchedOn() end

---@return boolean
function IsRadioFadedOut() end

---@return boolean
function IsRadioRetuning() end

---@param radioStation string
---@return boolean
function IsRadioStationFavourited(radioStation) end

---@param radioStation string
---@return boolean
function IsRadioStationVisible(radioStation) end

---@param rawKeyIndex number
---@return boolean
function IsRawKeyDown(rawKeyIndex) end

---@param rawKeyIndex number
---@return boolean
function IsRawKeyPressed(rawKeyIndex) end

---@param rawKeyIndex number
---@return boolean
function IsRawKeyReleased(rawKeyIndex) end

---@param rawKeyIndex number
---@return boolean
function IsRawKeyUp(rawKeyIndex) end

---@return boolean
function IsRecording() end

---@return boolean
function IsReportugcMenuOpen() end

---@return boolean
function IsRockstarBanned() end

---@return boolean
function IsRockstarMessageReadyForScript() end

---@param msgIndex number
---@return boolean
function IsScInboxValid(msgIndex) end

---@param scaleformIndex number
---@return boolean
function IsScaleformMovieDeleting(scaleformIndex) end

---@param method_return number
---@return boolean
function IsScaleformMovieMethodReturnValueReady(method_return) end

---@param scenarioGroup string
---@return boolean
function IsScenarioGroupEnabled(scenarioGroup) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 boolean
---@return boolean
function IsScenarioOccupied(p0, p1, p2, p3, p4) end

---@param scenarioType string
---@return boolean
function IsScenarioTypeEnabled(scenarioType) end

---@return boolean
function IsScreenFadedIn() end

---@return boolean
function IsScreenFadedOut() end

---@return boolean
function IsScreenFadingIn() end

---@return boolean
function IsScreenFadingOut() end

---@return boolean
function IsScreenblurFadeRunning() end

---@return boolean
function IsScriptGlobalShaking() end

---@return boolean
function IsScriptedConversationLoaded() end

---@return boolean
function IsScriptedConversationOngoing() end

---@param id number
---@return boolean
function IsScriptedHudComponentActive(id) end

---@param id number
---@return boolean
function IsScriptedHudComponentHiddenThisFrame(id) end

---@param ped Ped
---@param animDict string
---@param anim string
---@return boolean
function IsScriptedScenarioPedUsingConditionalAnim(ped, animDict, anim) end

---@param ped Ped
---@return boolean
function IsScriptedSpeechPlaying(ped) end

---@param ped Ped
---@return boolean
function IsScubaGearLightEnabled(ped) end

---@param vehicle Vehicle
---@param seatIndex number
---@return boolean
function IsSeatWarpOnly(vehicle, seatIndex) end

---@return boolean
function IsSeethroughActive() end

---@param eventType number
---@param x number
---@param y number
---@param z number
---@param radius number
---@return boolean
function IsShockingEventInSphere(eventType, x, y, z, radius) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@return boolean
function IsSniperBulletInArea(x1, y1, z1, x2, y2, z2) end
