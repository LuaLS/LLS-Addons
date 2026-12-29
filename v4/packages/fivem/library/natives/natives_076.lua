---@meta

---@param unused number
---@return boolean
function StreamvolIsValid(unused) end

---@param _string string
---@param outInteger? number
---@return boolean
---@return number
function StringToInt(_string, outInteger) end

---@param timeA number
---@param timeB number
---@return boolean
function SubtractAFromBAndCheckIfNegative(timeA, timeB) end

---@param timeA number
---@param timeB number
---@return boolean
function SubtractBFromAAndCheckIfNegative(timeA, timeB) end

function SuppressAgitationEventsNextFrame() end

---@param player Player
---@param crimeType number
function SuppressCrimeThisFrame(player, crimeType) end

function SuppressFrontendRenderingThisFrame() end

---@param eventType number
function SuppressShockingEventTypeNextFrame(eventType) end

function SuppressShockingEventsNextFrame() end

---@param eventType number
---@param enable boolean
function SupressRandomEventThisFrame(eventType, enable) end

---@param player Player
---@param crimeType number
function SwitchCrimeType(player, crimeType) end

---@param ped Ped
function SwitchInPlayer(ped) end

---@param ped Ped
---@param flags number
---@param switchType number
function SwitchOutPlayer(ped, flags, switchType) end

---@param name string
---@return boolean
function SwitchToInputMappingScheme(name) end

---@param name string
---@return boolean
function SwitchToInputMappingScheme_2(name) end

---@param ped Ped
---@param flags number
---@param switchType number
function SwitchToMultiFirstpart(ped, flags, switchType) end

---@param ped Ped
function SwitchToMultiSecondpart(ped) end

---@param trackId number
---@param state boolean
function SwitchTrainTrack(trackId, state) end

function TakeControlOfFrontend() end

---@param scene number
function TakeOwnershipOfSynchronizedScene(scene) end

---@param p0 number
---@return number
function Tan(p0) end

---@param ped Ped
---@param heading number
---@param timeout number
function TaskAchieveHeading(ped, heading, timeout) end

---@param ped Ped
---@param ped2 number
function TaskAgitatedAction(ped, ped2) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param time number
---@param bInstantBlendToAim boolean
---@param bPlayAimIntro boolean
function TaskAimGunAtCoord(ped, x, y, z, time, bInstantBlendToAim, bPlayAimIntro) end

---@param ped Ped
---@param entity Entity
---@param duration number
---@param bInstantBlendToAim boolean
function TaskAimGunAtEntity(ped, entity, duration, bInstantBlendToAim) end

---@param ped Ped
---@param scriptTask string|Hash
---@param bDisableBlockingClip boolean
---@param bInstantBlendToAim boolean
function TaskAimGunScripted(ped, scriptTask, bDisableBlockingClip, bInstantBlendToAim) end

---@param ped Ped
---@param targetPed number
---@param x number
---@param y number
---@param z number
---@param iGunTaskType string|Hash
---@param bDisableBlockingClip boolean
---@param bForceAim boolean
function TaskAimGunScriptedWithTarget(ped, targetPed, x, y, z, iGunTaskType, bDisableBlockingClip, bForceAim) end

---@param ped Ped
---@param target number
function TaskArrestPed(ped, target) end

---@param ped Ped
---@param boat number
---@param vehicleTarget number
---@param pedTarget number
---@param x number
---@param y number
---@param z number
---@param missionType number
---@param speed number
---@param drivingStyle number
---@param radius number
---@param missionFlags number
function TaskBoatMission(ped, boat, vehicleTarget, pedTarget, x, y, z, missionType, speed, drivingStyle, radius, missionFlags) end

---@param ped Ped
---@param target number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
function TaskChatToPed(ped, target, p2, p3, p4, p5, p6, p7) end

---@param p0 number
function TaskClearDefensiveArea(p0) end

---@param ped Ped
function TaskClearLookAt(ped) end

---@param ped Ped
---@param unused boolean
function TaskClimb(ped, unused) end

---@param ped Ped
---@param p1 number
function TaskClimbLadder(ped, p1) end

---@param ped Ped
---@param radius number
---@param p2 number
function TaskCombatHatedTargetsAroundPed(ped, radius, p2) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function TaskCombatHatedTargetsAroundPedTimed(p0, p1, p2, p3) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param radius number
---@param p5 number
function TaskCombatHatedTargetsInArea(ped, x, y, z, radius, p5) end

---@param ped Ped
---@param targetPed number
---@param p2 number
---@param p3 number
function TaskCombatPed(ped, targetPed, p2, p3) end

---@param p0 number
---@param ped Ped
---@param p2 number
---@param p3 number
function TaskCombatPedTimed(p0, ped, p2, p3) end

---@param ped Ped
---@param duration number
function TaskCower(ped, duration) end

---@param driverPed number
---@param targetPed number
---@param targetVehicle number
---@param targetX number
---@param targetY number
---@param targetZ number
---@param distanceToShoot number
---@param pedAccuracy number
---@param p8 boolean
---@param firingPattern string|Hash
function TaskDriveBy(driverPed, targetPed, targetVehicle, targetX, targetY, targetZ, distanceToShoot, pedAccuracy, p8, firingPattern) end

---@param ped Ped
---@param vehicle Vehicle
---@param timeout number
---@param seatIndex number
---@param speed number
---@param flag number
---@param p6 number
function TaskEnterVehicle(ped, vehicle, timeout, seatIndex, speed, flag, p6) end

---@param vehicle Vehicle
function TaskEveryoneLeaveVehicle(vehicle) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
function TaskExitCover(p0, p1, p2, p3, p4) end

---@param x number
---@param y number
---@param z number
function TaskExtendRoute(x, y, z) end

function TaskFlushRoute() end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param moveBlendRatio number
---@param time number
---@param radius number
---@param flags number
---@param finalHeading number
function TaskFollowNavMeshToCoord(ped, x, y, z, moveBlendRatio, time, radius, flags, finalHeading) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param speed number
---@param timeout number
---@param unkFloat number
---@param unkInt number
---@param unkX number
---@param unkY number
---@param unkZ number
---@param unk_40000f number
function TaskFollowNavMeshToCoordAdvanced(ped, x, y, z, speed, timeout, unkFloat, unkInt, unkX, unkY, unkZ, unk_40000f) end

---@param ped Ped
---@param speed number
---@param routeMode number
function TaskFollowPointRoute(ped, speed, routeMode) end

---@param ped Ped
---@param entity Entity
---@param offsetX number
---@param offsetY number
---@param offsetZ number
---@param movementSpeed number
---@param timeout number
---@param stoppingRange number
---@param persistFollowing boolean
function TaskFollowToOffsetOfEntity(ped, entity, offsetX, offsetY, offsetZ, movementSpeed, timeout, stoppingRange, persistFollowing) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
function TaskFollowWaypointRecording(p0, p1, p2, p3, p4) end

---@param ped Ped
---@param state string|Hash
---@param p2 boolean
function TaskForceMotionState(ped, state, p2) end

---@param ped Ped
---@param boat number
function TaskGetOffBoat(ped, boat) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param speed number
---@param timeout number
---@param targetHeading number
---@param distanceToSlide number
function TaskGoStraightToCoord(ped, x, y, z, speed, timeout, targetHeading, distanceToSlide) end

---@param entity1 number
---@param entity2 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
function TaskGoStraightToCoordRelativeToEntity(entity1, entity2, p2, p3, p4, p5, p6) end

---@param pedHandle number
---@param goToLocationX number
---@param goToLocationY number
---@param goToLocationZ number
---@param focusLocationX number
---@param focusLocationY number
---@param focusLocationZ number
---@param speed number
---@param shootAtEnemies boolean
---@param distanceToStopAt number
---@param noRoadsDistance number
---@param unkTrue boolean
---@param unkFlag number
---@param aimingFlag number
---@param firingPattern string|Hash
function TaskGoToCoordAndAimAtHatedEntitiesNearCoord(pedHandle, goToLocationX, goToLocationY, goToLocationZ, focusLocationX, focusLocationY, focusLocationZ, speed, shootAtEnemies, distanceToStopAt, noRoadsDistance, unkTrue, unkFlag, aimingFlag, firingPattern) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param fMoveBlendRatio number
---@param vehicle Vehicle
---@param bUseLongRangeVehiclePathing boolean
---@param drivingFlags number
---@param fMaxRangeToShootTargets number
function TaskGoToCoordAnyMeans(ped, x, y, z, fMoveBlendRatio, vehicle, bUseLongRangeVehiclePathing, drivingFlags, fMaxRangeToShootTargets) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param speed number
---@param p5 number
---@param p6 boolean
---@param walkingStyle number
---@param p8 number
---@param p9 number
---@param p10 number
---@param p11 number
function TaskGoToCoordAnyMeansExtraParams(ped, x, y, z, speed, p5, p6, walkingStyle, p8, p9, p10, p11) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param speed number
---@param p5 number
---@param p6 boolean
---@param walkingStyle number
---@param p8 number
---@param p9 number
---@param p10 number
---@param p11 number
---@param p12 number
function TaskGoToCoordAnyMeansExtraParamsWithCruiseSpeed(ped, x, y, z, speed, p5, p6, walkingStyle, p8, p9, p10, p11, p12) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param aimAtX number
---@param aimAtY number
---@param aimAtZ number
---@param moveSpeed number
---@param shoot boolean
---@param p9 number
---@param p10 number
---@param p11 boolean
---@param flags number
---@param p13 boolean
---@param firingPattern string|Hash
function TaskGoToCoordWhileAimingAtCoord(ped, x, y, z, aimAtX, aimAtY, aimAtZ, moveSpeed, shoot, p9, p10, p11, flags, p13, firingPattern) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param entityToAimAt number
---@param moveSpeed number
---@param shoot boolean
---@param targetRadius number
---@param slowDistance number
---@param useNavMesh boolean
---@param navFlags number
---@param instantBlendAtAim boolean
---@param firingPattern string|Hash
---@param time number
function TaskGoToCoordWhileAimingAtEntity(ped, x, y, z, entityToAimAt, moveSpeed, shoot, targetRadius, slowDistance, useNavMesh, navFlags, instantBlendAtAim, firingPattern, time) end

---@param entity Entity
---@param target number
---@param duration number
---@param distance number
---@param speed number
---@param p5 number
---@param p6 number
function TaskGoToEntity(entity, target, duration, distance, speed, p5, p6) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 boolean
---@param p7 number
---@param p8 number
---@param p9 boolean
---@param p10 boolean
---@param p11 number
function TaskGoToEntityWhileAimingAtCoord(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11) end

---@param ped Ped
---@param entityToWalkTo number
---@param entityToAimAt number
---@param speed number
---@param shootatEntity boolean
---@param p5 number
---@param p6 number
---@param p7 boolean
---@param p8 boolean
---@param firingPattern string|Hash
function TaskGoToEntityWhileAimingAtEntity(ped, entityToWalkTo, entityToAimAt, speed, shootatEntity, p5, p6, p7, p8, firingPattern) end

---@param ped Ped
---@param target number
---@param distanceToStopAt number
---@param StartAimingDist number
function TaskGotoEntityAiming(ped, target, distanceToStopAt, StartAimingDist) end

---@param ped Ped
---@param entity Entity
---@param duration number
---@param seekRadius number
---@param seekAngleDeg number
---@param moveBlendRatio number
---@param gotoEntityOffsetFlags number
function TaskGotoEntityOffset(ped, entity, duration, seekRadius, seekAngleDeg, moveBlendRatio, gotoEntityOffsetFlags) end

---@param ped Ped
---@param entity Entity
---@param duration number
---@param targetRadius number
---@param offsetX number
---@param offsetY number
---@param moveBlendRatio number
---@param gotoEntityOffsetFlags number
function TaskGotoEntityOffsetXy(ped, entity, duration, targetRadius, offsetX, offsetY, moveBlendRatio, gotoEntityOffsetFlags) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
function TaskGuardAssignedDefensiveArea(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 boolean
function TaskGuardCurrentPosition(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 number
---@param p10 number
function TaskGuardSphereDefensiveArea(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10) end

---@param ped Ped
---@param duration number
---@param facingPed number
---@param p3 number
---@param p4 boolean
function TaskHandsUp(ped, duration, facingPed, p3, p4) end

---@param pilot number
---@param entityToFollow number
---@param x number
---@param y number
---@param z number
function TaskHeliChase(pilot, entityToFollow, x, y, z) end

---@param pilot number
---@param heli1 number
---@param heli2 number
---@param p3 number
---@param p4 number
---@param p5 number
function TaskHeliEscortHeli(pilot, heli1, heli2, p3, p4, p5) end

---@param ped Ped
---@param heli number
---@param vehicleTarget number
---@param pedTarget number
---@param x number
---@param y number
---@param z number
---@param missionType number
---@param speed number
---@param radius number
---@param heading number
---@param height number
---@param minHeight number
---@param slowDist number
---@param missionFlags number
function TaskHeliMission(ped, heli, vehicleTarget, pedTarget, x, y, z, missionType, speed, radius, heading, height, minHeight, slowDist, missionFlags) end

---@param ped Ped
---@param unused boolean
function TaskJump(ped, unused) end

---@param ped Ped
---@param p1 number
---@param flags number
function TaskLeaveAnyVehicle(ped, p1, flags) end

---@param ped Ped
---@param vehicle Vehicle
---@param flags number
function TaskLeaveVehicle(ped, vehicle, flags) end

---@param entity Entity
---@param x number
---@param y number
---@param z number
---@param duration number
---@param p5 number
---@param p6 number
function TaskLookAtCoord(entity, x, y, z, duration, p5, p6) end

---@param ped Ped
---@param lookAt number
---@param duration number
---@param unknown1 number
---@param unknown2 number
function TaskLookAtEntity(ped, lookAt, duration, unknown1, unknown2) end

---@param ped Ped
---@param task string
---@param multiplier number
---@param p3 boolean
---@param animDict string
---@param flags number
function TaskMoveNetwork(ped, task, multiplier, p3, animDict, flags) end

---@param ped Ped
---@param p1 string
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 number
---@param p10 boolean
---@param animDict string
---@param flags number
function TaskMoveNetworkAdvanced(ped, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, animDict, flags) end

---@param ped Ped
---@param p1 string
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 number
---@param p10 boolean
---@param animDict string
---@param flags number
function TaskMoveNetworkAdvancedByName(ped, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, animDict, flags) end

---@param ped Ped
---@param task string
---@param multiplier number
---@param p3 boolean
---@param animDict string
---@param flags number
function TaskMoveNetworkByName(ped, task, multiplier, p3, animDict, flags) end

---@param ped Ped
---@param p1 string
---@param p3 number
---@param p4 boolean
---@param animDict string
---@param flags number
---@return number
function TaskMoveNetworkByNameWithInitParams(ped, p1, p3, p4, animDict, flags) end

---@param ped Ped
---@param p1 string
---@param p3 number
---@param p4 boolean
---@param animDict string
---@param flags number
---@return number
function TaskMoveNetworkScripted(ped, p1, p3, p4, animDict, flags) end

---@param ped Ped
---@param vehicle Vehicle
---@param timeOut number
---@param seat number
---@param speed number
function TaskOpenVehicleDoor(ped, vehicle, timeOut, seat, speed) end

---@param ped Ped
---@param p1 boolean
function TaskParachute(ped, p1) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
function TaskParachuteToTarget(ped, x, y, z) end

---@param ped Ped
---@param p1 string
---@param p2 number
---@param p3 boolean
---@param p4 boolean
function TaskPatrol(ped, p1, p2, p3, p4) end

---@param ped Ped
---@param ms number
function TaskPause(ped, ms) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param heading number
---@param duration number
function TaskPedSlideToCoord(ped, x, y, z, heading, duration) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param heading number
---@param p5 number
---@param p6 number
function TaskPedSlideToCoordHdgRate(ped, x, y, z, heading, p5, p6) end

---@param ped Ped
---@param taskSequenceId number
function TaskPerformSequence(ped, taskSequenceId) end

---@param ped Ped
---@param taskIndex number
---@param progress1 number
---@param progress2 number
function TaskPerformSequenceFromProgress(ped, taskIndex, progress1, progress2) end

---@param ped Ped
---@param taskSequenceId number
function TaskPerformSequenceLocally(ped, taskSequenceId) end

---@param pilot number
---@param entityToFollow number
---@param x number
---@param y number
---@param z number
function TaskPlaneChase(pilot, entityToFollow, x, y, z) end

---@param ped Ped
---@param vehicle Vehicle
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 number
function TaskPlaneGotoPreciseVtol(ped, vehicle, p2, p3, p4, p5, p6, p7, p8, p9) end

---@param pilot number
---@param plane number
---@param runwayStartX number
---@param runwayStartY number
---@param runwayStartZ number
---@param runwayEndX number
---@param runwayEndY number
---@param runwayEndZ number
function TaskPlaneLand(pilot, plane, runwayStartX, runwayStartY, runwayStartZ, runwayEndX, runwayEndY, runwayEndZ) end

---@param ped Ped
---@param vehicle Vehicle
---@param targetVehicle number
---@param targetPed number
---@param fTargetCoordX number
---@param fTargetCoordY number
---@param fTargetCoordZ number
---@param iMissionIndex number
---@param fCruiseSpeed number
---@param fTargetReachedDist number
---@param fOrientation number
---@param iFlightHeight number
---@param iMinHeightAboveTerrain number
---@param bPrecise boolean
function TaskPlaneMission(ped, vehicle, targetVehicle, targetPed, fTargetCoordX, fTargetCoordY, fTargetCoordZ, iMissionIndex, fCruiseSpeed, fTargetReachedDist, fOrientation, iFlightHeight, iMinHeightAboveTerrain, bPrecise) end

---@param pilot number
---@param aircraft number
---@param xPos number
---@param yPos number
---@param zPos number
---@param fCruiseSpeed number
---@param fTargetReachedDist number
function TaskPlaneTaxi(pilot, aircraft, xPos, yPos, zPos, fCruiseSpeed, fTargetReachedDist) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param heading number
function TaskPlantBomb(ped, x, y, z, heading) end

---@param ped Ped
---@param animDictionary string
---@param animationName string
---@param blendInSpeed number
---@param blendOutSpeed number
---@param duration number
---@param flag number
---@param playbackRate number
---@param lockX boolean
---@param lockY boolean
---@param lockZ boolean
function TaskPlayAnim(ped, animDictionary, animationName, blendInSpeed, blendOutSpeed, duration, flag, playbackRate, lockX, lockY, lockZ) end

---@param ped Ped
---@param animDictionary string
---@param animationName string
---@param posX number
---@param posY number
---@param posZ number
---@param rotX number
---@param rotY number
---@param rotZ number
---@param blendInSpeed number
---@param blendOutSpeed number
---@param duration number
---@param flag number
---@param animTime number
---@param p14 number
---@param p15 number
function TaskPlayAnimAdvanced(ped, animDictionary, animationName, posX, posY, posZ, rotX, rotY, rotZ, blendInSpeed, blendOutSpeed, duration, flag, animTime, p14, p15) end

---@param ped Ped
---@param animDict string
---@param animation string
---@param boneMaskType string
---@param p4 number
---@param p5 number
---@param p6 boolean
---@param p7 boolean
function TaskPlayPhoneGestureAnimation(ped, animDict, animation, boneMaskType, p4, p5, p6, p7) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param timeout number
---@param p5 boolean
---@param p6 number
---@param p7 boolean
---@param p8 boolean
---@param p9 number
---@param p10 boolean
function TaskPutPedDirectlyIntoCover(ped, x, y, z, timeout, p5, p6, p7, p8, p9, p10) end

---@param ped Ped
---@param meleeTarget number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 boolean
function TaskPutPedDirectlyIntoMelee(ped, meleeTarget, p2, p3, p4, p5) end

---@param ped Ped
---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param minZ number
---@param ropeId number
---@param clipset string
---@param p10 number
function TaskRappelDownWall(ped, x1, y1, z1, x2, y2, z2, minZ, ropeId, clipset, p10) end

---@param ped Ped
---@param unused number
function TaskRappelFromHeli(ped, unused) end

---@param ped Ped
---@param fleeTarget number
function TaskReactAndFleePed(ped, fleeTarget) end

---@param ped Ped
---@param unused boolean
function TaskReloadWeapon(ped, unused) end

---@param ped Ped
---@param p4 number
---@param p5 number
---@return number
---@return number
---@return number
function TaskScriptedAnimation(ped, p4, p5) end

---@param ped Ped
---@param target number
---@param duration number
---@param p3 boolean
function TaskSeekCoverFromPed(ped, target, duration, p3) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param duration number
---@param p5 boolean
function TaskSeekCoverFromPos(ped, x, y, z, duration, p5) end

---@param ped Ped
---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param p7 number
---@param p8 boolean
function TaskSeekCoverToCoords(ped, x1, y1, z1, x2, y2, z2, p7, p8) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 boolean
function TaskSeekCoverToCoverPoint(p0, p1, p2, p3, p4, p5, p6) end

---@param ped Ped
---@param toggle boolean
function TaskSetBlockingOfNonTemporaryEvents(ped, toggle) end

---@param ped Ped
---@param p1 string|Hash
function TaskSetDecisionMaker(ped, p1) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
function TaskSetSphereDefensiveArea(p0, p1, p2, p3, p4) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param moveBlendRatio number
---@param radius number
function TaskSharkCircleCoord(ped, x, y, z, moveBlendRatio, radius) end

---@param ped Ped
---@param eventHandle number
function TaskShockingEventReact(ped, eventHandle) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param duration number
---@param firingPattern string|Hash
function TaskShootAtCoord(ped, x, y, z, duration, firingPattern) end

---@param entity Entity
---@param target number
---@param duration number
---@param firingPattern string|Hash
function TaskShootAtEntity(entity, target, duration, firingPattern) end

---@param ped Ped
---@param vehicle Vehicle
function TaskShuffleToNextVehicleSeat(ped, vehicle) end

---@param ped Ped
function TaskSkyDive(ped) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param distance number
---@param time number
---@param p6 boolean
---@param p7 boolean
function TaskSmartFleeCoord(ped, x, y, z, distance, time, p6, p7) end

---@param ped Ped
---@param fleeTarget number
---@param distance number
---@param fleeTime number
---@param p4 boolean
---@param p5 boolean
function TaskSmartFleePed(ped, fleeTarget, distance, fleeTime, p4, p5) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param heading number
---@param scenarioName string
function TaskStandGuard(ped, x, y, z, heading, scenarioName) end

---@param ped Ped
---@param time number
function TaskStandStill(ped, time) end
