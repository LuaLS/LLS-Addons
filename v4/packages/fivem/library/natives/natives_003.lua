---@meta

---@param textLabel string
function BeginTextCommandScaleformString(textLabel) end

---@param textLabel string
function BeginTextCommandSetBlipName(textLabel) end

---@param text string
function BeginTextCommandThefeedPost(text) end

---@param gxtEntry string
function BeginTextCommandTimer(gxtEntry) end

---@param text string
function BeginTextCommandWidth(text) end

---@param textLabel string
function BeginTextComponent(textLabel) end

---@param contextName string
function BgEndContext(contextName) end

---@param contextHash string|Hash
function BgEndContextHash(contextHash) end

---@param contextName string
function BgStartContext(contextName) end

---@param contextHash string|Hash
function BgStartContextHash(contextHash) end

---@param vehicle Vehicle
function BlipSiren(vehicle) end

---@param ped Ped
---@param shouldBlock boolean
---@param suppressOutgoingNetworkSpeech boolean
function BlockAllSpeechFromPed(ped, shouldBlock, suppressOutgoingNetworkSpeech) end

---@param blocked boolean
function BlockDeathJingle(blocked) end

---@param name string|Hash
---@param eventType number
function BlockDecisionMakerEvent(name, eventType) end

---@param dispatchService number
---@param toggle boolean
function BlockDispatchServiceResourceCreation(dispatchService, toggle) end

---@param ped Ped
---@param toggle boolean
function BlockPedDeadBodyShockingEvents(ped, toggle) end

---@param groupName string
---@param contextBlockTarget number
function BlockSpeechContextGroup(groupName, contextBlockTarget) end

function BlockWeaponWheelThisFrame() end

---@param entity Entity
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 number
---@param p10 boolean
function BreakEntityGlass(entity, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10) end

---@param p0 number
---@param p1 number
---@param p2 boolean
function BreakObjectFragmentChild(p0, p1, p2) end

---@param vehicle Vehicle
---@param wheelIndex number
---@param leaveDebrisTrail boolean
---@param deleteWheel boolean
---@param unknownFlag boolean
---@param putOnFire boolean
function BreakOffVehicleWheel(vehicle, wheelIndex, leaveDebrisTrail, deleteWheel, unknownFlag, putOnFire) end

---@param vehicle Vehicle
---@param distance number
---@param duration number
---@param bControlVerticalVelocity boolean
function BringVehicleToHalt(vehicle, distance, duration, bControlVerticalVelocity) end

---@return boolean
function BusyspinnerIsDisplaying() end

---@return boolean
function BusyspinnerIsOn() end

function BusyspinnerOff() end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@return number
function CalculateTravelDistanceBetweenPoints(x1, y1, z1, x2, y2, z2) end

---@param miniMap number
---@param fnName string
---@return boolean
function CallMinimapScaleformFunction(miniMap, fnName) end

---@param scaleform number
---@param methodName string
---@param param1 number
---@param param2 number
---@param param3 number
---@param param4 number
---@param param5 number
function CallScaleformMovieFunctionFloatParams(scaleform, methodName, param1, param2, param3, param4, param5) end

---@param scaleform number
---@param methodName string
---@param floatParam1 number
---@param floatParam2 number
---@param floatParam3 number
---@param floatParam4 number
---@param floatParam5 number
---@param stringParam1 string
---@param stringParam2 string
---@param stringParam3 string
---@param stringParam4 string
---@param stringParam5 string
function CallScaleformMovieFunctionMixedParams(scaleform, methodName, floatParam1, floatParam2, floatParam3, floatParam4, floatParam5, stringParam1, stringParam2, stringParam3, stringParam4, stringParam5) end

---@param scaleform number
---@param methodName string
---@param param1 string
---@param param2 string
---@param param3 string
---@param param4 string
---@param param5 string
function CallScaleformMovieFunctionStringParams(scaleform, methodName, param1, param2, param3, param4, param5) end

---@param scaleform number
---@param method string
function CallScaleformMovieFunctionVoid(scaleform, method) end

---@param scaleform number
---@param method string
function CallScaleformMovieMethod(scaleform, method) end

---@param scaleform number
---@param methodName string
---@param param1 number
---@param param2 number
---@param param3 number
---@param param4 number
---@param param5 number
function CallScaleformMovieMethodWithNumber(scaleform, methodName, param1, param2, param3, param4, param5) end

---@param scaleform number
---@param methodName string
---@param floatParam1 number
---@param floatParam2 number
---@param floatParam3 number
---@param floatParam4 number
---@param floatParam5 number
---@param stringParam1 string
---@param stringParam2 string
---@param stringParam3 string
---@param stringParam4 string
---@param stringParam5 string
function CallScaleformMovieMethodWithNumberAndString(scaleform, methodName, floatParam1, floatParam2, floatParam3, floatParam4, floatParam5, stringParam1, stringParam2, stringParam3, stringParam4, stringParam5) end

---@param scaleform number
---@param methodName string
---@param param1 string
---@param param2 string
---@param param3 string
---@param param4 string
---@param param5 string
function CallScaleformMovieMethodWithString(scaleform, methodName, param1, param2, param3, param4, param5) end

---@param boat number
---@return boolean
function CanAnchorBoatHere(boat) end

---@param boat number
---@return boolean
function CanAnchorBoatHereIgnorePlayers(boat) end

---@param boat number
---@return boolean
function CanAnchorBoatHere_2(boat) end

---@param boat number
---@return boolean
function CanBoatBeAnchored(boat) end

---@param boat number
---@return boolean
function CanBoatBeAnchored_2(boat) end

---@param cargobob number
---@param entity Entity
---@return boolean
function CanCargobobPickUpEntity(cargobob, entity) end

---@return boolean
function CanCreateRandomBikeRider() end

---@return boolean
function CanCreateRandomCops() end

---@return boolean
function CanCreateRandomDriver() end

---@param unk boolean
---@return boolean
function CanCreateRandomPed(unk) end

---@param ped Ped
---@return boolean
function CanKnockPedOffVehicle(ped) end

---@return boolean
function CanPayGoon() end

---@param player Player
---@param ped Ped
---@return boolean
function CanPedHearPlayer(player, ped) end

---@param ped Ped
---@param target number
---@return boolean
function CanPedInCombatSeeTarget(ped, target) end

---@param ped Ped
---@return boolean
function CanPedRagdoll(ped) end

---@param ped1 number
---@param ped2 number
---@return boolean
function CanPedSeeHatedPed(ped1, ped2) end

---@param ped1 number
---@param ped2 number
---@return boolean
function CanPedSeePed(ped1, ped2) end

---@param ped Ped
---@param speechName string
---@param allowBackupPVGs boolean
---@return boolean
function CanPedSpeak(ped, speechName, allowBackupPVGs) end

---@return boolean
function CanPhoneBeSeenOnScreen() end

---@return boolean
function CanPlayOnline() end

---@param playerSrc string
---@return boolean
function CanPlayerStartCommerceSession(playerSrc) end

---@param player Player
---@return boolean
function CanPlayerStartMission(player) end

---@param ped_amt number
---@param vehicle_amt number
---@param object_amt number
---@param pickup_amt number
---@return boolean
function CanRegisterMissionEntities(ped_amt, vehicle_amt, object_amt, pickup_amt) end

---@param amount number
---@return boolean
function CanRegisterMissionObjects(amount) end

---@param amount number
---@return boolean
function CanRegisterMissionPeds(amount) end

---@param amount number
---@return boolean
function CanRegisterMissionPickups(amount) end

---@param amount number
---@return boolean
function CanRegisterMissionVehicles(amount) end

---@return boolean
function CanRequestAssetsForCutsceneEntity() end

---@param cutsceneEntName string
---@param modelHash string|Hash
---@return boolean
function CanSetEnterStateForRegisteredEntity(cutsceneEntName, modelHash) end

---@param p0 boolean
---@return boolean
function CanSetExitStateForCamera(p0) end

---@param cutsceneEntName string
---@param modelHash string|Hash
---@return boolean
function CanSetExitStateForRegisteredEntity(cutsceneEntName, modelHash) end

---@param vehicle Vehicle
---@param seatIndex number
---@return boolean
function CanShuffleSeat(vehicle, seatIndex) end

---@param weaponHash string|Hash
---@return boolean
function CanUseWeaponOnParachute(weaponHash) end

---@param vehicle Vehicle
---@return boolean
function CanVehicleParachuteBeActivated(vehicle) end

---@param vehicle Vehicle
---@return boolean
function CanVehicleReceiveCbRadio(vehicle) end

function CancelAllPoliceReports() end

function CancelCurrentPoliceReport() end

function CancelEvent() end

---@param eventName string
---@return boolean
function CancelMusicEvent(eventName) end

function CancelOnscreenKeyboard() end

function CancelStuntJump() end

---@param interiorID number
---@param toggle boolean
function CapInterior(interiorID, toggle) end

---@param cargobob number
---@param isActive boolean
function CargobobMagnetGrabVehicle(cargobob, isActive) end

function CascadeShadowsClearShadowSampleType() end

---@param toggle boolean
function CascadeShadowsEnableEntityTracker(toggle) end

function CascadeShadowsInitSession() end

---@param p0 boolean
function CascadeShadowsSetAircraftMode(p0) end

---@param p0 number
---@param p1 boolean
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 boolean
---@param p7 number
function CascadeShadowsSetCascadeBounds(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 number
function CascadeShadowsSetCascadeBoundsScale(p0) end

---@param p0 boolean
function CascadeShadowsSetDynamicDepthMode(p0) end

---@param p0 number
function CascadeShadowsSetDynamicDepthValue(p0) end

---@param p0 number
function CascadeShadowsSetEntityTrackerScale(p0) end

---@param _type string
function CascadeShadowsSetShadowSampleType(_type) end

function CascadeshadowsResetType() end

---@param _type string
function CascadeshadowsSetType(_type) end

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
function CastRayPointToPoint(x1, y1, z1, x2, y2, z2, flags, entity, p8) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param radius number
---@param flags number
---@param entity Entity
---@param p9 number
---@return number
function Cast_3dRayPointToPoint(x1, y1, z1, x2, y2, z2, radius, flags, entity, p9) end

---@param value number
---@return number
function Ceil(value) end

---@param active boolean
---@param bGoFirstPerson boolean
function CellCamActivate(active, bGoFirstPerson) end

---@param toggle boolean
function CellCamActivateSelfieMode(toggle) end

---@param toggle boolean
function CellCamDisableThisFrame(toggle) end

---@param entity Entity
---@return boolean
function CellCamIsCharVisibleNoFaceCheck(entity) end

---@param direction number
function CellCamMoveFinger(direction) end

---@param p0 number
function CellCamSetDistance(p0) end

---@param p0 number
function CellCamSetHeadHeight(p0) end

---@param p0 number
function CellCamSetHeadPitch(p0) end

---@param p0 number
function CellCamSetHeadRoll(p0) end

---@param p0 number
function CellCamSetHorizontalOffset(p0) end

---@param toggle boolean
function CellCamSetLean(toggle) end

---@param p0 number
function CellCamSetRoll(p0) end

---@param p0 number
function CellCamSetVerticalOffset(p0) end

function CenterPlayerOnRadarThisFrame() end

---@param cash number
---@param bank number
function ChangeFakeMpCash(cash, bank) end

---@param player Player
---@param ped Ped
---@param b2 boolean
---@param resetDamage boolean
function ChangePlayerPed(player, ped, b2, resetDamage) end

---@param minimum number
---@param maximum number
function ClampGameplayCamPitch(minimum, maximum) end

---@param minimum number
---@param maximum number
function ClampGameplayCamYaw(minimum, maximum) end

---@param p0 number
function CleanItemset(p0) end

function CleanupAsyncInstall() end

---@param p0 number
---@param p1 boolean
function ClearAdditionalText(p0, p1) end

function ClearAllBlipRoutes() end

function ClearAllBrokenGlass() end

function ClearAllHelpMessages() end

---@param ped Ped
function ClearAllPedProps(ped) end

---@param ped Ped
function ClearAllPedVehicleForcedSeatUsage(ped) end

---@param zoneListName string
---@param forceUpdate boolean
function ClearAmbientZoneListState(zoneListName, forceUpdate) end

---@param zoneName string
---@param forceUpdate boolean
function ClearAmbientZoneState(zoneName, forceUpdate) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param width number
---@param p7 boolean
---@param p8 boolean
---@param p9 boolean
---@param p10 boolean
---@param p11 boolean
function ClearAngledAreaOfVehicles(x1, y1, z1, x2, y2, z2, width, p7, p8, p9, p10, p11) end

---@param X number
---@param Y number
---@param Z number
---@param radius number
---@param p4 boolean
---@param ignoreCopCars boolean
---@param ignoreObjects boolean
---@param p7 boolean
function ClearArea(X, Y, Z, radius, p4, ignoreCopCars, ignoreObjects, p7) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param p4 boolean
---@param p5 boolean
---@param p6 boolean
---@param p7 boolean
function ClearAreaLeaveVehicleHealth(x, y, z, radius, p4, p5, p6, p7) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param createNetEvent boolean
function ClearAreaOfCops(x, y, z, radius, createNetEvent) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param p4 boolean
---@param p5 boolean
---@param p6 boolean
---@param p7 boolean
function ClearAreaOfEverything(x, y, z, radius, p4, p5, p6, p7) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param flags number
function ClearAreaOfObjects(x, y, z, radius, flags) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param createNetEvent boolean
function ClearAreaOfPeds(x, y, z, radius, createNetEvent) end
