---@meta

---@param ped Ped
---@param scenarioName string
---@param x number
---@param y number
---@param z number
---@param heading number
---@param timeToLeave number
---@param playIntro boolean
---@param warp boolean
function TaskStartScenarioAtPosition(ped, scenarioName, x, y, z, heading, timeToLeave, playIntro, warp) end

---@param ped Ped
---@param scenarioName string
---@param timeToLeave number
---@param playIntroClip boolean
function TaskStartScenarioInPlace(ped, scenarioName, timeToLeave, playIntroClip) end

---@param ped Ped
function TaskStayInCover(ped) end

---@param killer number
---@param target number
---@param actionType string|Hash
---@param p3 number
---@param p4 number
function TaskStealthKill(killer, target, actionType, p3, p4) end

---@param ped Ped
function TaskStopPhoneGestureAnimation(ped) end

---@param p0 number
---@param submarine number
---@param x number
---@param y number
---@param z number
---@param p5 number
function TaskSubmarineGotoAndStop(p0, submarine, x, y, z, p5) end

---@param ped Ped
---@param p1 boolean
function TaskSwapWeapon(ped, p1) end

---@param ped Ped
---@param anim string
---@param p2 string
---@param p3 string
---@param p4 string
---@param p5 number
---@param vehicle Vehicle
---@param p7 number
---@param p8 number
function TaskSweepAimEntity(ped, anim, p2, p3, p4, p5, vehicle, p7, p8) end

---@param p0 number
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 number
---@param p10 number
---@return number
---@return number
---@return number
---@return number
function TaskSweepAimPosition(p0, p5, p6, p7, p8, p9, p10) end

---@param ped Ped
---@param scene number
---@param animDictionary string
---@param animationName string
---@param speed number
---@param speedMultiplier number
---@param duration number
---@param flag number
---@param playbackRate number
---@param p9 number
function TaskSynchronizedScene(ped, scene, animDictionary, animationName, speed, speedMultiplier, duration, flag, playbackRate, p9) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
function TaskThrowProjectile(ped, x, y, z) end

---@param p0 boolean
---@param p1 boolean
function TaskToggleDuck(p0, p1) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param duration number
function TaskTurnPedToFaceCoord(ped, x, y, z, duration) end

---@param ped Ped
---@param entity Entity
---@param duration number
function TaskTurnPedToFaceEntity(ped, entity, duration) end

---@param ped Ped
---@param p1 number
function TaskUseMobilePhone(ped, p1) end

---@param ped Ped
---@param duration number
function TaskUseMobilePhoneTimed(ped, duration) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
function TaskUseNearestScenarioChainToCoord(p0, p1, p2, p3, p4, p5) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
function TaskUseNearestScenarioChainToCoordWarp(p0, p1, p2, p3, p4, p5) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param distance number
---@param duration number
function TaskUseNearestScenarioToCoord(ped, x, y, z, distance, duration) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param radius number
---@param p5 number
function TaskUseNearestScenarioToCoordWarp(ped, x, y, z, radius, p5) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
function TaskVehicleAimAtCoord(ped, x, y, z) end

---@param ped Ped
---@param target number
function TaskVehicleAimAtPed(ped, target) end

---@param driver number
---@param targetEnt number
function TaskVehicleChase(driver, targetEnt) end

---@param ped Ped
---@param vehicle Vehicle
---@param x number
---@param y number
---@param z number
---@param speed number
---@param p6 number
---@param vehicleModel string|Hash
---@param drivingMode number
---@param stopRange number
---@param p10 number
function TaskVehicleDriveToCoord(ped, vehicle, x, y, z, speed, p6, vehicleModel, drivingMode, stopRange, p10) end

---@param ped Ped
---@param vehicle Vehicle
---@param x number
---@param y number
---@param z number
---@param speed number
---@param drivingStyle number
---@param stopRange number
function TaskVehicleDriveToCoordLongrange(ped, vehicle, x, y, z, speed, drivingStyle, stopRange) end

---@param ped Ped
---@param vehicle Vehicle
---@param speed number
---@param drivingStyle number
function TaskVehicleDriveWander(ped, vehicle, speed, drivingStyle) end

---@param ped Ped
---@param vehicle Vehicle
---@param targetVehicle number
---@param mode number
---@param speed number
---@param drivingStyle number
---@param minDistance number
---@param p7 number
---@param noRoadsDistance number
function TaskVehicleEscort(ped, vehicle, targetVehicle, mode, speed, drivingStyle, minDistance, p7, noRoadsDistance) end

---@param driver number
---@param vehicle Vehicle
---@param targetEntity number
---@param speed number
---@param drivingStyle number
---@param minDistance number
function TaskVehicleFollow(driver, vehicle, targetEntity, speed, drivingStyle, minDistance) end

---@param ped Ped
---@param vehicle Vehicle
---@param WPRecording string
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 boolean
---@param p9 number
function TaskVehicleFollowWaypointRecording(ped, vehicle, WPRecording, p3, p4, p5, p6, p7, p8, p9) end

---@param ped Ped
---@param vehicle Vehicle
---@param x number
---@param y number
---@param z number
---@param speed number
---@param behaviorFlag number
---@param stoppingRange number
function TaskVehicleGotoNavmesh(ped, vehicle, x, y, z, speed, behaviorFlag, stoppingRange) end

---@param pilot number
---@param vehicle Vehicle
---@param entityToFollow number
---@param targetSpeed number
---@param p4 number
---@param radius number
---@param altitude number
---@param p7 number
function TaskVehicleHeliProtect(pilot, vehicle, entityToFollow, targetSpeed, p4, radius, altitude, p7) end

---@param ped Ped
---@param vehicle Vehicle
---@param vehicleTarget number
---@param missionType number
---@param speed number
---@param drivingStyle number
---@param radius number
---@param straightLineDist number
---@param DriveAgainstTraffic boolean
function TaskVehicleMission(ped, vehicle, vehicleTarget, missionType, speed, drivingStyle, radius, straightLineDist, DriveAgainstTraffic) end

---@param ped Ped
---@param vehicle Vehicle
---@param x number
---@param y number
---@param z number
---@param missionType number
---@param speed number
---@param drivingStyle number
---@param radius number
---@param straightLineDist number
---@param DriveAgainstTraffic boolean
function TaskVehicleMissionCoorsTarget(ped, vehicle, x, y, z, missionType, speed, drivingStyle, radius, straightLineDist, DriveAgainstTraffic) end

---@param ped Ped
---@param vehicle Vehicle
---@param pedTarget number
---@param missionType number
---@param speed number
---@param drivingStyle number
---@param radius number
---@param straightLineDist number
---@param DriveAgainstTraffic boolean
function TaskVehicleMissionPedTarget(ped, vehicle, pedTarget, missionType, speed, drivingStyle, radius, straightLineDist, DriveAgainstTraffic) end

---@param ped Ped
---@param vehicle Vehicle
---@param x number
---@param y number
---@param z number
---@param heading number
---@param mode number
---@param radius number
---@param keepEngineOn boolean
function TaskVehiclePark(ped, vehicle, x, y, z, heading, mode, radius, keepEngineOn) end

---@param vehicle Vehicle
---@param animationSet string
---@param animationName string
function TaskVehiclePlayAnim(vehicle, animationSet, animationName) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param p4 number
function TaskVehicleShootAtCoord(ped, x, y, z, p4) end

---@param ped Ped
---@param target number
---@param p2 number
function TaskVehicleShootAtPed(ped, target, p2) end

---@param driver number
---@param vehicle Vehicle
---@param action number
---@param time number
function TaskVehicleTempAction(driver, vehicle, action, time) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param radius number
---@param minimalLength number
---@param timeBetweenWalks number
function TaskWanderInArea(ped, x, y, z, radius, minimalLength, timeBetweenWalks) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function TaskWanderSpecific(p0, p1, p2, p3) end

---@param ped Ped
---@param p1 number
---@param p2 number
function TaskWanderStandard(ped, p1, p2) end

---@param ped Ped
---@param time number
---@param canPeekAndAim boolean
---@param forceInitialFacingDirection boolean
---@param forceFaceLeft boolean
---@param coverIndex number
function TaskWarpPedDirectlyIntoCover(ped, time, canPeekAndAim, forceInitialFacingDirection, forceFaceLeft, coverIndex) end

---@param ped Ped
---@param vehicle Vehicle
---@param seatIndex number
function TaskWarpPedIntoVehicle(ped, vehicle, seatIndex) end

---@param ped Ped
---@param target number
---@param time number
---@param p3 number
function TaskWrithe(ped, target, time, p3) end

---@param playerSrc string
---@param reason string
function TempBanPlayer(playerSrc, reason) end

---@param scriptName string
function TerminateAllScriptsWithThisName(scriptName) end

function TerminateThisThread() end

---@param threadId number
function TerminateThread(threadId) end

---@param toggle boolean
function TerraingridActivate(toggle) end

---@param lowR number
---@param lowG number
---@param lowB number
---@param lowAlpha number
---@param R number
---@param G number
---@param B number
---@param Alpha number
---@param highR number
---@param highG number
---@param highB number
---@param highAlpha number
function TerraingridSetColours(lowR, lowG, lowB, lowAlpha, R, G, B, Alpha, highR, highG, highB, highAlpha) end

---@param x number
---@param y number
---@param z number
---@param p3 number
---@param rotation number
---@param p5 number
---@param width number
---@param height number
---@param p8 number
---@param scale number
---@param glowIntensity number
---@param normalHeight number
---@param heightDiff number
function TerraingridSetParams(x, y, z, p3, rotation, p5, width, height, p8, scale, glowIntensity, normalHeight, heightDiff) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param flag number
---@return boolean
---@return vector3
function TestProbeAgainstAllWater(x1, y1, z1, x2, y2, z2, flag) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@return boolean
---@return vector3
function TestProbeAgainstWater(x1, y1, z1, x2, y2, z2) end

---@param x number
---@param y number
---@param z number
---@param flag number
---@param height? number
---@return boolean
---@return number
function TestVerticalProbeAgainstAllWater(x, y, z, flag, height) end

---@param p0 number
---@return string
function TextureDownloadGetName(p0) end

---@param p0 number
---@return boolean
function TextureDownloadHasFailed(p0) end

---@param p0 number
function TextureDownloadRelease(p0) end

---@param FilePath string
---@param Name string
---@param p3 boolean
---@return number
---@return number
function TextureDownloadRequest(FilePath, Name, p3) end

---@param txdString1 string
---@param txnString1 string
---@param txdString2 string
---@param txnString2 string
function ThefeedAddTxdRef(txdString1, txnString1, txdString2, txnString2) end

function ThefeedAutoPostGametipsOff() end

function ThefeedAutoPostGametipsOn() end

function ThefeedClearAnimpostfx() end

function ThefeedClearFrozenPost() end

function ThefeedCommentTeleportPoolOff() end

function ThefeedCommentTeleportPoolOn() end

function ThefeedDisable() end

function ThefeedDisableBaselineOffset() end

function ThefeedDisableLoadingScreenTips() end

function ThefeedDisplayLoadingScreenTips() end

function ThefeedEnable() end

function ThefeedEnableBaselineOffset() end

function ThefeedFlushPersistent() end

function ThefeedFlushQueue() end

function ThefeedForceRenderOff() end

function ThefeedForceRenderOn() end

function ThefeedFreezeNextPost() end

---@return number
function ThefeedGetCurrentNotification() end

---@return number
function ThefeedGetFirstVisibleDeleteRemaining() end

function ThefeedHideGtaoTooltips() end

function ThefeedHideThisFrame() end

---@return boolean
function ThefeedIsPaused() end

---@param hudColorIndex number
function ThefeedNextPostBackgroundColor(hudColorIndex) end

---@param toggle boolean
function ThefeedOnlyShowTooltips(toggle) end

function ThefeedPause() end

---@param notificationId number
function ThefeedRemoveItem(notificationId) end

function ThefeedResetAllParameters() end

function ThefeedResume() end

---@param red number
---@param green number
---@param blue number
---@param alpha number
function ThefeedSetAnimpostfxColor(red, green, blue, alpha) end

---@param count number
function ThefeedSetAnimpostfxCount(count) end

---@param toggle boolean
function ThefeedSetAnimpostfxSound(toggle) end

---@param toggle boolean
function ThefeedSetFlushAnimpostfx(toggle) end

---@param hudColorIndex number
function ThefeedSetNextPostBackgroundColor(hudColorIndex) end

function ThefeedSetNextPostPersistent() end

---@param pos number
function ThefeedSetScriptedMenuHeight(pos) end

function ThefeedShowGtaoTooltips() end

function ThefeedSpsExtendWidescreenOff() end

function ThefeedSpsExtendWidescreenOn() end

---@param txdString1 string
---@param txnString1 string
---@param txdString2 string
---@param txnString2 string
function ThefeedUpdateItemTexture(txdString1, txnString1, txdString2, txnString2) end

---@return number
function Timera() end

---@return number
function Timerb() end

---@return number
function Timestep() end

---@param FilePath string
---@param Name string
---@param p2 boolean
---@return number
function TitleTextureDownloadRequest(FilePath, Name, p2) end

---@param value number
---@return number
function ToFloat(value) end

---@param toggle boolean
function TogglePausedRenderphases(toggle) end

---@param toggle boolean
function ToggleShowOptionalStuntJumpCamera(toggle) end

---@param toggle boolean
function ToggleStealthRadar(toggle) end

---@param player Player
---@param pickupHash string|Hash
---@param toggle boolean
function ToggleUsePickupsForPlayer(player, pickupHash, toggle) end

---@param vehicle Vehicle
---@param modType number
---@param toggle boolean
function ToggleVehicleMod(vehicle, modType, toggle) end

---@param object Object
function TrackObjectVisibility(object) end

---@param vehicle Vehicle
function TrackVehicleVisibility(vehicle) end

---@param vehicle Vehicle
---@param instantly boolean
function TransformStormbergToRoadVehicle(vehicle, instantly) end

---@param vehicle Vehicle
---@param instantly boolean
function TransformStormbergToWaterVehicle(vehicle, instantly) end

---@param vehicle Vehicle
---@param instantly boolean
function TransformSubmarineToVehicle(vehicle, instantly) end

---@param vehicle Vehicle
---@param instantly boolean
function TransformToCar(vehicle, instantly) end

---@param vehicle Vehicle
---@param instantly boolean
function TransformToSubmarine(vehicle, instantly) end

---@param vehicle Vehicle
---@param instantly boolean
function TransformVehicleToSubmarine(vehicle, instantly) end

---@param transitionTime number
---@return boolean
function TransitionFromBlurred(transitionTime) end

---@param transitionTime number
---@return boolean
function TransitionToBlurred(transitionTime) end

---@param eventName string
---@param eventTarget string
---@param eventPayload string
---@param payloadLength number
function TriggerClientEventInternal(eventName, eventTarget, eventPayload, payloadLength) end

---@param eventName string
---@param eventPayload string
---@param payloadLength number
function TriggerEventInternal(eventName, eventPayload, payloadLength) end

---@param eventName string
---@param eventTarget string
---@param eventPayload string
---@param payloadLength number
---@param bps number
function TriggerLatentClientEventInternal(eventName, eventTarget, eventPayload, payloadLength, bps) end

---@param eventName string
---@param eventPayload string
---@param payloadLength number
---@param bps number
function TriggerLatentServerEventInternal(eventName, eventPayload, payloadLength, bps) end

---@param eventName string
---@return boolean
function TriggerMusicEvent(eventName) end

---@param transitionTime number
---@return boolean
function TriggerScreenblurFadeIn(transitionTime) end

---@param transitionTime number
---@return boolean
function TriggerScreenblurFadeOut(transitionTime) end

---@param player Player
---@param p1 number
---@param scriptHash string|Hash
---@return boolean
function TriggerScriptCrcCheckOnPlayer(player, p1, scriptHash) end

---@param eventGroup number
---@param eventDataSize number
---@param playerBits number
---@return number
function TriggerScriptEvent(eventGroup, eventDataSize, playerBits) end
