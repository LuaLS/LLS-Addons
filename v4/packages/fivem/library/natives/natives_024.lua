---@meta

---@return boolean
function IsSniperInverted() end

---@return boolean
function IsSocialClubActive() end

---@return boolean
function IsSocialclubBanned() end

---@param player Player
---@return boolean
function IsSpecialAbilityActive(player) end

---@param player Player
---@return boolean
function IsSpecialAbilityEnabled(player) end

---@param player Player
---@return boolean
function IsSpecialAbilityMeterFull(player) end

---@param playerModel string|Hash
---@return boolean
function IsSpecialAbilityUnlocked(playerModel) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@return boolean
function IsSphereVisible(x, y, z, radius) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@return boolean
function IsSphereVisibleToAnotherMachine(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@return boolean
function IsSphereVisibleToPlayer(p0, p1, p2, p3, p4) end

---@return boolean
function IsSrlLoaded() end

---@return boolean
function IsSteamVersion() end

---@return boolean
function IsStoreAvailableToUser() end

---@return boolean
function IsStreamPlaying() end

---@param p0 number
---@return boolean
function IsStreamingAdditionalText(p0) end

---@param registerAs string
---@return boolean
function IsStreamingFileReady(registerAs) end

---@return boolean
function IsStreamvolActive() end

---@param _string string
---@return boolean
function IsStringNull(_string) end

---@param _string string
---@return boolean
function IsStringNullOrEmpty(_string) end

---@return boolean
function IsStuntJumpInProgress() end

---@return boolean
function IsStuntJumpMessageShowing() end

---@return boolean
function IsSubtitlePreferenceSwitchedOn() end

---@return boolean
function IsSwitchReadyForDescent() end

---@return boolean
function IsSwitchSkippingDescent() end

---@param sceneID number
---@return boolean
function IsSynchronizedSceneHoldLastFrame(sceneID) end

---@param sceneID number
---@return boolean
function IsSynchronizedSceneLooped(sceneID) end

---@param sceneId number
---@return boolean
function IsSynchronizedSceneRunning(sceneId) end

---@return boolean
function IsSystemUiBeingDisplayed() end

---@param ped Ped
---@return boolean
function IsTaskMoveNetworkActive(ped) end

---@param ped Ped
---@return boolean
function IsTaskMoveNetworkReadyForTransition(ped) end

---@param vehicle Vehicle
---@return boolean
function IsTaxiLightOn(vehicle) end

---@param ped Ped
---@return boolean
function IsTennisMode(ped) end

---@return boolean
function IsTextChatActive() end

---@return boolean
function IsThisAMinigameScript() end

---@param model string|Hash
---@return boolean
function IsThisModelABicycle(model) end

---@param model string|Hash
---@return boolean
function IsThisModelABike(model) end

---@param model string|Hash
---@return boolean
function IsThisModelABoat(model) end

---@param model string|Hash
---@return boolean
function IsThisModelACar(model) end

---@param model string|Hash
---@return boolean
function IsThisModelAHeli(model) end

---@param model string|Hash
---@return boolean
function IsThisModelAJetski(model) end

---@param model string|Hash
---@return boolean
function IsThisModelAPlane(model) end

---@param model string|Hash
---@return boolean
function IsThisModelAQuadbike(model) end

---@param model string|Hash
---@return boolean
function IsThisModelASubmersible(model) end

---@param model string|Hash
---@return boolean
function IsThisModelATrain(model) end

---@param model string|Hash
---@return boolean
function IsThisModelAnAmphibiousCar(model) end

---@param model string|Hash
---@return boolean
function IsThisModelAnAmphibiousQuadbike(model) end

---@param model string|Hash
---@return boolean
function IsThisModelAnEmergencyBoat(model) end

---@param threadId number
---@return boolean
function IsThreadActive(threadId) end

---@param timeA number
---@param timeB number
---@return boolean
function IsTimeEqualTo(timeA, timeB) end

---@param timeA number
---@param timeB number
---@return boolean
function IsTimeLessThan(timeA, timeB) end

---@param timeA number
---@param timeB number
---@return boolean
function IsTimeMoreThan(timeA, timeB) end

---@param vehicle Vehicle
---@param modType number
---@return boolean
function IsToggleModOn(vehicle, modType) end

---@param track number
---@return boolean
function IsTrackEnabled(track) end

---@param track number
---@return boolean
function IsTrackSwitchedOff(track) end

---@param ped Ped
---@return boolean
function IsTrackedPedVisible(ped) end

---@param point number
---@return boolean
function IsTrackedPointVisible(point) end

---@param train number
---@return boolean
function IsTrainCaboose(train) end

---@param vehicle Vehicle
---@param seatIndex number
---@return boolean
function IsTurretSeat(vehicle, seatIndex) end

---@param videoCliphash string|Hash
---@return boolean
function IsTvPlaylistItemPlaying(videoCliphash) end

---@return boolean
function IsUiLoadingMultiplayer() end

---@param playerId Player
---@return boolean
function IsUpdatingMpGamerTagNameAndCrewDetails(playerId) end

---@param padIndex number
---@return boolean
function IsUsingKeyboard(padIndex) end

---@param padIndex number
---@return boolean
function IsUsingKeyboard_2(padIndex) end

---@param interior number
---@return boolean
function IsValidInterior(interior) end

---@param playerId Player
---@return boolean
function IsValidMpGamerTagMovie(playerId) end

---@param vehicle Vehicle
---@param checkRoofExtras boolean
---@return boolean
function IsVehicleAConvertible(vehicle, checkRoofExtras) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleAlarmActivated(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleAlarmSet(vehicle) end

---@param cargobob number
---@param vehicleAttached number
---@return boolean
function IsVehicleAttachedToCargobob(cargobob, vehicleAttached) end

---@param towTruck number
---@param vehicle Vehicle
---@return boolean
function IsVehicleAttachedToTowTruck(towTruck, vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleAttachedToTrailer(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleAudiblyDamaged(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleBeingHalted(vehicle) end

---@param vehicle Vehicle
---@param frontBumper boolean
---@return boolean
function IsVehicleBumperBouncing(vehicle, frontBumper) end

---@param vehicle Vehicle
---@param front boolean
---@return boolean
function IsVehicleBumperBrokenOff(vehicle, front) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleDamaged(vehicle) end

---@param veh number
---@param doorID number
---@return boolean
function IsVehicleDoorDamaged(veh, doorID) end

---@param vehicle Vehicle
---@param doorIndex number
---@return boolean
function IsVehicleDoorFullyOpen(vehicle, doorIndex) end

---@param vehicle Vehicle
---@param isOnFireCheck boolean
---@return boolean
function IsVehicleDriveable(vehicle, isOnFireCheck) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleEngineOn(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleEngineOnFire(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleEngineStarting(vehicle) end

---@param vehicle Vehicle
---@param extraId number
---@return boolean
function IsVehicleExtraTurnedOn(vehicle, extraId) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleHighDetail(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleInBurnout(vehicle) end

---@param garageName string
---@param vehicle Vehicle
---@return boolean
function IsVehicleInGarageArea(garageName, vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleInSubmarineMode(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleInteriorLightOn(vehicle) end

---@param vehicle Vehicle
---@param modType number
---@param modIndex number
---@return boolean
function IsVehicleModGen9Exclusive(vehicle, modType, modIndex) end

---@param vehicle Vehicle
---@param modType number
---@param modIndex number
---@return boolean
function IsVehicleModHswExclusive(vehicle, modType, modIndex) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleModLoadDone(vehicle) end

---@param vehicle Vehicle
---@param model string|Hash
---@return boolean
function IsVehicleModel(vehicle, model) end

---@param vehicle Vehicle
---@param entity Entity
---@return boolean
function IsVehicleNearEntity(vehicle, entity) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleNeedsToBeHotwired(vehicle) end

---@param vehicle Vehicle
---@param index number
---@return boolean
function IsVehicleNeonLightEnabled(vehicle, index) end

---@param vehicleNodeId number
---@return boolean
function IsVehicleNodeIdValid(vehicleNodeId) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleOnAllWheels(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleOnBoostPad(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleParachuteActive(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehiclePreviouslyOwnedByPlayer(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleRadioEnabled(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleRadioLoud(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleRadioOn(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleRocketBoostActive(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleSearchlightOn(vehicle) end

---@param ped Ped
---@param vehicle Vehicle
---@param seatIndex number
---@param checkSide boolean
---@param leftSide boolean
---@return boolean
function IsVehicleSeatAccessible(ped, vehicle, seatIndex, checkSide, leftSide) end

---@param vehicle Vehicle
---@param seatIndex number
---@return boolean
function IsVehicleSeatFree(vehicle, seatIndex) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleShopResprayAllowed(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleSirenAudioOn(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleSirenOn(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleSirenSoundOn(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleSlipstreamLeader(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleSprayable(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleStolen(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleStopped(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleStoppedAtTrafficLights(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleStuckOnRoof(vehicle) end

---@param vehicle Vehicle
---@param p1 number
---@param p2 number
---@return boolean
function IsVehicleStuckTimerUp(vehicle, p1, p2) end

---@param vehicle Vehicle
---@param wheelID number
---@param completely boolean
---@return boolean
function IsVehicleTyreBurst(vehicle, wheelID, completely) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleVisible(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsVehicleWanted(vehicle) end

---@param weaponHash string|Hash
---@param vehicle Vehicle
---@param owner number
---@return boolean
function IsVehicleWeaponDisabled(weaponHash, vehicle, owner) end

---@param vehicle Vehicle
---@param wheelIndex number
---@return boolean
function IsVehicleWheelBrokenOff(vehicle, wheelIndex) end

---@param vehicle Vehicle
---@param windowIndex number
---@return boolean
function IsVehicleWindowIntact(vehicle, windowIndex) end

---@return boolean
function IsWarningMessageActive() end

---@return boolean
function IsWarningMessageActive_2() end

---@return boolean
function IsWarningMessageReadyForControl() end

---@return boolean
function IsWaypointActive() end
