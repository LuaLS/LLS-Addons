---@meta

---@param x number
---@param y number
---@param z number
---@param radius number
---@param createNetEvent boolean
function ClearAreaOfProjectiles(x, y, z, radius, createNetEvent) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param p4 boolean
---@param p5 boolean
---@param p6 boolean
---@param p7 boolean
---@param p8 boolean
function ClearAreaOfVehicles(x, y, z, radius, p4, p5, p6, p7, p8) end

---@param offset number
---@return number
function ClearBit(offset) end

function ClearBrief() end

function ClearCloudHat() end

---@param radioStation string
function ClearCustomRadioTrackList(radioStation) end

---@param name string|Hash
---@param eventType number
function ClearDecisionMakerEventResponse(name, eventType) end

function ClearDrawOrigin() end

---@param ped Ped
function ClearDrivebyTaskUnderneathDrivingTask(ped) end

function ClearDynamicPauseMenuErrorMessage() end

---@param entity Entity
function ClearEntityLastDamageEntity(entity) end

---@param entity Entity
function ClearEntityLastWeaponDamage(entity) end

function ClearExtraTimecycleModifier() end

---@param ped Ped
function ClearFacialClipsetOverride(ped) end

---@param ped Ped
function ClearFacialIdleAnimOverride(ped) end

---@param hudIndex number
---@param p1 boolean
function ClearFloatingHelp(hudIndex, p1) end

function ClearFocus() end

---@param garageHash string|Hash
---@param isNetwork boolean
function ClearGarageArea(garageHash, isNetwork) end

function ClearGpsCustomRoute() end

---@param index number
function ClearGpsDisabledZoneAtIndex(index) end

function ClearGpsFlags() end

function ClearGpsMultiRoute() end

function ClearGpsPlayerWaypoint() end

function ClearGpsRaceTrack() end

function ClearHdArea() end

---@param toggle boolean
function ClearHelp(toggle) end

---@param entity Entity
function ClearInteriorForEntity(entity) end

function ClearLastDrivenVehicle() end

function ClearLaunchParams() end

---@param vehicle Vehicle
function ClearNitrous(vehicle) end

---@param pos number
function ClearNotificationsPos(pos) end

---@param garageHash string|Hash
---@param vehicles boolean
---@param peds boolean
---@param objects boolean
---@param isNetwork boolean
function ClearObjectsInsideGarage(garageHash, vehicles, peds, objects, isNetwork) end

function ClearOverrideWeather() end

---@param ped Ped
---@param stance number
---@param p2 number
function ClearPedAlternateMovementAnim(ped, stance, p2) end

---@param ped Ped
---@param p1 number
function ClearPedAlternateWalkAnim(ped, p1) end

---@param ped Ped
function ClearPedBloodDamage(ped) end

---@param ped Ped
---@param p1 number
function ClearPedBloodDamageByZone(ped, p1) end

---@param ped Ped
function ClearPedCoverClipsetOverride(ped) end

---@param ped Ped
---@param p1 number
---@param p2 string
function ClearPedDamageDecalByZone(ped, p1, p2) end

---@param ped Ped
function ClearPedDecorations(ped) end

---@param ped Ped
function ClearPedDecorationsLeaveScars(ped) end

---@param ped Ped
function ClearPedDriveByClipsetOverride(ped) end

---@param ped Ped
function ClearPedEnvDirt(ped) end

---@param ped Ped
function ClearPedFacialDecorations(ped) end

function ClearPedInPauseMenu() end

---@param ped Ped
function ClearPedLastDamageBone(ped) end

---@param ped Ped
function ClearPedLastWeaponDamage(ped) end

function ClearPedNonCreationArea() end

---@param ped Ped
function ClearPedParachutePackVariation(ped) end

---@param ped Ped
---@param propId number
function ClearPedProp(ped, propId) end

---@param ped Ped
function ClearPedScriptTaskIfRunningThreatResponseNonTempTask(ped) end

---@param ped Ped
function ClearPedScubaGearVariation(ped) end

---@param ped Ped
function ClearPedSecondaryTask(ped) end

---@param ped Ped
function ClearPedStoredHatProp(ped) end

---@param ped Ped
function ClearPedTasks(ped) end

---@param ped Ped
function ClearPedTasksImmediately(ped) end

---@param ped Ped
function ClearPedWetness(ped) end

---@param player Player
function ClearPlayerHasDamagedAtLeastOneNonAnimalPed(player) end

---@param player Player
function ClearPlayerHasDamagedAtLeastOnePed(player) end

---@param player Player
function ClearPlayerParachuteModelOverride(player) end

---@param player Player
function ClearPlayerParachutePackModelOverride(player) end

---@param player Player
function ClearPlayerParachuteVariationOverride(player) end

---@param player Player
function ClearPlayerReserveParachuteModelOverride(player) end

---@overload fun(player: string)
---@param player Player
function ClearPlayerWantedLevel(player) end

---@param scheduleId number
function ClearPopscheduleOverrideVehicleModel(scheduleId) end

function ClearPrints() end

function ClearRaceGalleryBlips() end

---@param ped Ped
---@param flags number
function ClearRagdollBlockingFlags(ped, flags) end

---@param relationship number
---@param group1 string|Hash
---@param group2 string|Hash
function ClearRelationshipBetweenGroups(relationship, group1, group2) end

function ClearReminderMessage() end

function ClearReplayStats() end

function ClearRestartCustomPosition() end

---@param entity Entity
function ClearRoomForEntity(entity) end

function ClearRoomForGameViewport() end

---@param taskSequenceId number
function ClearSequenceTask(taskSequenceId) end

function ClearSmallPrints() end

function ClearTacticalAnalysisPoints() end

---@param p0 string
function ClearThisPrint(p0) end

function ClearTimecycleModifier() end

---@param tvChannel number
function ClearTvChannelPlaylist(tvChannel) end

---@param vehicle Vehicle
function ClearVehicleCustomPrimaryColour(vehicle) end

---@param vehicle Vehicle
function ClearVehicleCustomSecondaryColour(vehicle) end

function ClearVehicleGeneratorAreaOfInterest() end

function ClearVehiclePhoneExplosiveDevice() end

---@param vehicle Vehicle
function ClearVehicleRouteHistory(vehicle) end

---@param vehicle Vehicle
function ClearVehicleTasks(vehicle) end

---@param vehicle Vehicle
function ClearVehicleXenonLightsCustomColor(vehicle) end

---@param transitionTimeInMs number
function ClearWeatherTypeNowPersistNetwork(transitionTimeInMs) end

function ClearWeatherTypePersist() end

---@param ped Ped
---@param isNetwork boolean
---@param bScriptHostPed boolean
---@param copyHeadBlendFlag boolean
---@return Ped
function ClonePed(ped, isNetwork, bScriptHostPed, copyHeadBlendFlag) end

---@param ped Ped
---@param heading number
---@param isNetwork boolean
---@param bScriptHostPed boolean
---@param p4 number
---@return number
function ClonePedEx(ped, heading, isNetwork, bScriptHostPed, p4) end

---@param ped Ped
---@param targetPed number
function ClonePedToTarget(ped, targetPed) end

---@param ped Ped
---@param targetPed number
---@param p2 number
function ClonePedToTargetEx(ped, targetPed, p2) end

---@param ped Ped
---@param heading number
---@param isNetwork boolean
---@param bScriptHostPed boolean
---@param p4 number
---@return number
function ClonePed_2(ped, heading, isNetwork, bScriptHostPed, p4) end

---@param sourceModifierName string
---@param clonedModifierName string
---@return number
function CloneTimecycleModifier(sourceModifierName, clonedModifierName) end

---@param vehicle Vehicle
function CloseBombBayDoors(vehicle) end

function CloseMultiplayerChat() end

function ClosePatrolRoute() end

---@param taskSequenceId number
function CloseSequenceTask(taskSequenceId) end

function CloseSocialClubMenu() end

function CloudCheckAvailability() end

---@param p0 string
---@return number
function CloudDeleteMemberFile(p0) end

---@param handle number
---@return boolean
function CloudDidRequestSucceed(handle) end

---@return boolean
function CloudGetAvailabilityCheckResult() end

---@param handle number
---@return boolean
function CloudHasRequestCompleted(handle) end

---@return boolean
function CloudIsCheckingAvailability() end

---@param tex number
function CommitRuntimeTexture(tex) end

---@param str1 string
---@param str2 string
---@param matchCase boolean
---@param maxLength number
---@return number
function CompareStrings(str1, str2, matchCase, maxLength) end

---@param vehicle Vehicle
---@param state number
function ControlLandingGear(vehicle, state) end

---@param ped Ped
---@return boolean
function ControlMountedWeapon(ped) end

---@param posixTime number
---@param timeStructure? number
---@return number
function ConvertPosixTime(posixTime, timeStructure) end

---@param src number
---@param size number
---@return number
function CopyMemory(src, size) end

---@param sourceVehicle number
---@param targetVehicle number
function CopyVehicleDamages(sourceVehicle, targetVehicle) end

---@param value number
---@return number
function Cos(value) end

---@param srcCoord1X number
---@param srcCoord1Y number
---@param srcCoord1Z number
---@param srcCoord2X number
---@param srcCoord2Y number
---@param srcCoord2Z number
---@param fWidth number
---@param weaponPositionX number
---@param weaponPositionY number
---@param weaponPositionZ number
---@param weaponHash string|Hash
---@return number
function CreateAirDefenceAngledArea(srcCoord1X, srcCoord1Y, srcCoord1Z, srcCoord2X, srcCoord2Y, srcCoord2Z, fWidth, weaponPositionX, weaponPositionY, weaponPositionZ, weaponHash) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param weaponPositionX number
---@param weaponPositionY number
---@param weaponPositionZ number
---@param weaponHash string|Hash
---@return number
function CreateAirDefenceSphere(x, y, z, radius, weaponPositionX, weaponPositionY, weaponPositionZ, weaponHash) end

---@param srcCoord1X number
---@param srcCoord1Y number
---@param srcCoord1Z number
---@param srcCoord2X number
---@param srcCoord2Y number
---@param srcCoord2Z number
---@param fWidth number
---@param weaponPositionX number
---@param weaponPositionY number
---@param weaponPositionZ number
---@param weaponHash string|Hash
---@return number
function CreateAirDefenseArea(srcCoord1X, srcCoord1Y, srcCoord1Z, srcCoord2X, srcCoord2Y, srcCoord2Z, fWidth, weaponPositionX, weaponPositionY, weaponPositionZ, weaponHash) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param weaponPositionX number
---@param weaponPositionY number
---@param weaponPositionZ number
---@param weaponHash string|Hash
---@return number
function CreateAirDefenseSphere(x, y, z, radius, weaponPositionX, weaponPositionY, weaponPositionZ, weaponHash) end

---@param pickupHash string|Hash
---@param posX number
---@param posY number
---@param posZ number
---@param flags number
---@param value number
---@param modelHash string|Hash
---@param returnHandle boolean
---@param p8 boolean
---@return number
function CreateAmbientPickup(pickupHash, posX, posY, posZ, flags, value, modelHash, returnHandle, p8) end

---@param name string
---@return number
function CreateAudioSubmix(name) end

---@param camName string
---@param active boolean
---@return Cam
function CreateCam(camName, active) end

---@param camName string
---@param posX number
---@param posY number
---@param posZ number
---@param rotX number
---@param rotY number
---@param rotZ number
---@param fov number
---@param active boolean
---@param rotationOrder number
---@return Cam
function CreateCamWithParams(camName, posX, posY, posZ, rotX, rotY, rotZ, fov, active, rotationOrder) end

---@param camHash string|Hash
---@param active boolean
---@return number
function CreateCamera(camHash, active) end

---@param camHash string|Hash
---@param posX number
---@param posY number
---@param posZ number
---@param rotX number
---@param rotY number
---@param rotZ number
---@param fov number
---@param active boolean
---@param rotationOrder number
---@return number
function CreateCameraWithParams(camHash, posX, posY, posZ, rotX, rotY, rotZ, fov, active, rotationOrder) end

---@param _type number
---@param posX1 number
---@param posY1 number
---@param posZ1 number
---@param posX2 number
---@param posY2 number
---@param posZ2 number
---@param diameter number
---@param red number
---@param green number
---@param blue number
---@param alpha number
---@param reserved number
---@return number
function CreateCheckpoint(_type, posX1, posY1, posZ1, posX2, posY2, posZ2, diameter, red, green, blue, alpha, reserved) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param entity Entity
function CreateCinematicShot(p0, p1, p2, entity) end

---@param x number
---@param y number
---@param radius number
---@return number
function CreateColshapeCircle(x, y, radius) end

---@param x number
---@param y number
---@param z number
---@param width number
---@param depth number
---@param height number
---@return number
function CreateColshapeCuboid(x, y, z, width, depth, height) end
