---@meta

---@param shouldPlay boolean
function ForceAmbientSiren(shouldPlay) end

---@param enable boolean
function ForceCinematicRenderingThisUpdate(enable) end

---@param cleanupFlags number
function ForceCleanup(cleanupFlags) end

---@param name string
---@param cleanupFlags number
function ForceCleanupForAllThreadsWithThisName(name, cleanupFlags) end

---@param id number
---@param cleanupFlags number
function ForceCleanupForThreadWithThisId(id, cleanupFlags) end

function ForceCloseReportugcMenu() end

function ForceCloseTextInputBox() end

---@param entity Entity
function ForceEntityAiAndAnimationUpdate(entity) end

function ForceGameStatePlaying() end

function ForceLightningFlash() end

---@param radioStation string
---@param trackListName string
---@param timeOffsetMilliseconds number
function ForceMusicTrackList(radioStation, trackListName, timeOffsetMilliseconds) end

---@param ped Ped
---@param forceAiPreCameraUpdate boolean
---@param forceZeroTimestep boolean
function ForcePedAiAndAnimationUpdate(ped, forceAiPreCameraUpdate, forceZeroTimestep) end

---@param ped Ped
---@param motionStateHash string|Hash
---@param shouldReset boolean
---@param updateState number
---@param forceAIPreCameraUpdate boolean
---@return boolean
function ForcePedMotionState(ped, motionStateHash, shouldReset, updateState, forceAIPreCameraUpdate) end

function ForcePedPanicWalla() end

---@param ped Ped
function ForcePedToOpenParachute(ped) end

---@param p0 number
function ForcePickupRegenerate(p0) end

---@param vehicle Vehicle
---@param p1 boolean
function ForcePlaybackRecordedVehicleUpdate(vehicle, p1) end

---@param radioStation string
---@param trackListName string
---@param timeOffsetMilliseconds number
function ForceRadioTrackListPosition(radioStation, trackListName, timeOffsetMilliseconds) end

---@param toggle boolean
function ForceRenderInGameUi(toggle) end

---@param entity Entity
---@param interior number
---@param roomHashKey string|Hash
function ForceRoomForEntity(entity, interior, roomHashKey) end

---@param interiorID number
---@param roomHashKey string|Hash
function ForceRoomForGameViewport(interiorID, roomHashKey) end

---@param enabled boolean
function ForceSnowPass(enabled) end

function ForceSocialClubUpdate() end

---@return number
function ForceSonarBlipsThisFrame() end

---@param submarine number
---@param time number
function ForceSubmarineNeurtalBuoyancy(submarine, time) end

---@param vehicle Vehicle
---@param toggle boolean
function ForceSubmarineSurfaceMode(vehicle, toggle) end

---@param vehicle Vehicle
---@param gameObjectName string
function ForceUseAudioGameObject(vehicle, gameObjectName) end

---@param vehicle Vehicle
---@param gameObjectName string
function ForceVehicleEngineAudio(vehicle, gameObjectName) end

---@param vehicle Vehicle
---@param force boolean
function ForceVehicleEngineSynth(vehicle, force) end

---@param x number
---@param y number
---@param z number
---@param rad number
---@param p4 number
---@param p5 number
---@return number
function FormatFocusHeading(x, y, z, rad, p4, p5) end

---@param traceData any
---@return string
function FormatStackTrace(traceData) end

---@param time number
---@return string
function FormatTime(time) end

function FreeMemoryForHighQualityPhoto() end

function FreeMemoryForLowQualityPhoto() end

function FreeMemoryForMissionCreatorPhoto() end

---@param entity Entity
---@param toggle boolean
function FreezeEntityPosition(entity, toggle) end

function FreezeMicrophone() end

---@param ped Ped
function FreezePedCameraRotation(ped) end

---@param radioStation string
function FreezeRadioStation(radioStation) end

---@param vehicle Vehicle
function FullyChargeNitrous(vehicle) end

---@param x number
---@param y number
---@param z number
---@param p3 boolean
---@return number
---@return number
---@return number
---@return number
function GenerateDirectionsToCoord(x, y, z, p3) end

---@param achievement number
---@return number
function GetAchievementProgress(achievement) end

---@param achievement number
---@return number
function GetAchievementProgression(achievement) end

---@return number
---@return number
function GetActiveScreenResolution() end

---@param vehicle Vehicle
---@return number
function GetActiveVehicleMissionType(vehicle) end

---@return number
function GetActiveWebsiteId() end

---@return number
---@return number
function GetActualScreenResolution() end

---@param ped Ped
---@return number
function GetAiBlip(ped) end

---@param ped Ped
---@return number
function GetAiBlip_2(ped) end

---@param playerSrc string
---@return number
function GetAirDragMultiplierForPlayersVehicle(playerSrc) end

---@param aircraft number
---@return number
function GetAircraftBombCount(aircraft) end

---@param aircraft number
---@return number
function GetAircraftCountermeasureCount(aircraft) end

---@return any
function GetAllRopes() end

---@return any
function GetAllTrackJunctions() end

---@return any
function GetAllVehicleModels() end

---@return number
function GetAllocatedStackSize() end

---@return boolean
function GetAllowMovementWhileZoomed() end

---@return number
function GetAmbientPedRangeMultiplier() end

---@return number
function GetAmbientVehicleRangeMultiplier() end

---@param ped Ped
---@return number
function GetAmbientVoiceNameHash(ped) end

---@param ped Ped
---@param weaponHash string|Hash
---@param ammo? number
---@return boolean
---@return number
function GetAmmoInClip(ped, weaponHash, ammo) end

---@param ped Ped
---@param weaponhash string|Hash
---@return number
function GetAmmoInPedWeapon(ped, weaponhash) end

---@param vehicle Vehicle
---@param seat number
---@param ammo number
---@return boolean
function GetAmmoInVehicleWeaponClip(vehicle, seat, ammo) end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@return number
function GetAngleBetween_2dVectors(x1, y1, x2, y2) end

---@param animDict string
---@param animName string
---@return number
function GetAnimDuration(animDict, animName) end

---@param animDict string
---@param animName string
---@param x number
---@param y number
---@param z number
---@param xRot number
---@param yRot number
---@param zRot number
---@param p8 number
---@param p9 number
---@return vector3
function GetAnimInitialOffsetPosition(animDict, animName, x, y, z, xRot, yRot, zRot, p8, p9) end

---@param animDict string
---@param animName string
---@param x number
---@param y number
---@param z number
---@param xRot number
---@param yRot number
---@param zRot number
---@param p8 number
---@param p9 number
---@return vector3
function GetAnimInitialOffsetRotation(animDict, animName, x, y, z, xRot, yRot, zRot, p8, p9) end

---@param aircraft number
---@return boolean
function GetAreBombBayDoorsOpen(aircraft) end

---@return boolean
function GetAreCameraControlsDisabled() end

---@param physicalAspect boolean
---@return number
function GetAspectRatio(physicalAspect) end

---@return number
function GetAudibleMusicTrackTextId() end

---@param p3 number
---@param p4 boolean
---@return boolean
---@return number
---@return number
function GetBaseElementMetadata(p3, p4) end

---@return number
function GetBenchmarkIterationsFromCommandLine() end

---@return number
function GetBenchmarkPassFromCommandLine() end

---@return number
function GetBenchmarkTime() end

---@param ped Ped
---@param ignoreAmmoCount boolean
---@return number
function GetBestPedWeapon(ped, ignoreAmmoCount) end

---@param binkMovie number
---@return number
function GetBinkMovieTime(binkMovie) end

---@param _var number
---@param rangeStart number
---@param rangeEnd number
---@return number
function GetBitsInRange(_var, rangeStart, rangeEnd) end

---@param blip Blip
---@return number
function GetBlipAlpha(blip) end

---@param blip Blip
---@return number
function GetBlipColour(blip) end

---@param blip Blip
---@return vector3
function GetBlipCoords(blip) end

---@param entity Entity
---@return number
function GetBlipFromEntity(entity) end

---@param blip Blip
---@return number
function GetBlipHudColour(blip) end

---@param blip Blip
---@return vector3
function GetBlipInfoIdCoord(blip) end

---@param blip Blip
---@return number
function GetBlipInfoIdDisplay(blip) end

---@param blip Blip
---@return number
function GetBlipInfoIdEntityIndex(blip) end

---@return number
function GetBlipInfoIdIterator() end

---@param blip Blip
---@return number
function GetBlipInfoIdPickupIndex(blip) end

---@param blip Blip
---@return number
function GetBlipInfoIdType(blip) end

---@param blip Blip
---@return number
function GetBlipRotation(blip) end

---@param self Blip
---@return number
function GetBlipSprite(self) end

---@param boat number
---@return boolean
function GetBoatAnchor(boat) end

---@param vehicle Vehicle
---@return number
function GetBoatBoomPositionRatio(vehicle) end

---@param vehicle Vehicle
---@param p1 boolean
function GetBoatBoomPositionRatio_2(vehicle, p1) end

---@param vehicle Vehicle
---@param p1 boolean
function GetBoatBoomPositionRatio_3(vehicle, p1) end

---@param modelHash string|Hash
---@return number
function GetBoatVehicleModelAgility(modelHash) end

---@param toggle boolean
function GetBroadcastFinshedLosSound(toggle) end

---@param x number
---@param y number
---@return number
function GetCalmingQuadAtCoords(x, y) end

---@param waterQuad number
---@return boolean
---@return number
---@return number
---@return number
---@return number
function GetCalmingQuadBounds(waterQuad) end

---@return number
function GetCalmingQuadCount() end

---@param waterQuad number
---@param calmingQuadDampening? number
---@return boolean
---@return number
function GetCalmingQuadDampening(waterQuad, calmingQuadDampening) end

---@return number
function GetCamActiveViewModeContext() end

---@param cam Cam
---@return number
function GetCamAnimCurrentPhase(cam) end

---@param cam Cam
---@return vector3
function GetCamCoord(cam) end

---@param cam Cam
---@return number
function GetCamDofStrength(cam) end

---@param cam Cam
---@return number
function GetCamFarClip(cam) end

---@param cam Cam
---@return number
function GetCamFarDof(cam) end

---@param cam Cam
---@return number
function GetCamFov(cam) end

---@param camera number
---@return vector3
---@return vector3
---@return vector3
---@return vector3
function GetCamMatrix(camera) end

---@param cam Cam
---@return number
function GetCamNearClip(cam) end

---@param cam Cam
---@return number
function GetCamNearDof(cam) end

---@param cam Cam
---@param rotationOrder number
---@return vector3
function GetCamRot(cam, rotationOrder) end

---@param cam Cam
---@return number
function GetCamSplineNodeIndex(cam) end

---@param cam Cam
---@return number
function GetCamSplineNodePhase(cam) end

---@param cam Cam
---@return number
function GetCamSplinePhase(cam) end

---@param context number
---@return number
function GetCamViewModeForContext(context) end

---@param vehicle Vehicle
---@return boolean
function GetCanVehicleJump(vehicle) end

---@param cargobob number
---@return vector3
function GetCargobobHookPosition(cargobob) end

---@return number
function GetCauseOfMostRecentForceCleanup() end

---@param entity Entity
---@return vector3
function GetCgoffset(entity) end

---@param p0 number
---@return string
function GetClipSetForScriptedGunTask(p0) end

---@return number
function GetClockDayOfMonth() end

---@return number
function GetClockDayOfWeek() end

---@return number
function GetClockHours() end

---@return number
function GetClockMinutes() end

---@return number
function GetClockMonth() end

---@return number
function GetClockSeconds() end

---@return number
function GetClockYear() end
