---@meta

---@param entity Entity
---@param red number
---@param green number
---@param blue number
---@param alpha number
function SetEntityIconColor(entity, red, green, blue, alpha) end

---@param entity Entity
---@param toggle boolean
function SetEntityIconVisibility(entity, toggle) end

---@param entity Entity
---@param ignore boolean
function SetEntityIgnoreRequestControlFilter(entity, ignore) end

---@param entity Entity
---@param toggle boolean
function SetEntityInvincible(entity, toggle) end

---@param entity Entity
---@param p1 boolean
---@param p2 number
function SetEntityIsTargetPriority(entity, p1, p2) end

---@param entity Entity
---@param toggle boolean
function SetEntityLights(entity, toggle) end

---@param entity Entity
---@param toggle boolean
function SetEntityLoadCollisionFlag(entity, toggle) end

---@param entity Entity
function SetEntityLocallyInvisible(entity) end

---@param entity Entity
function SetEntityLocallyVisible(entity) end

---@param entity Entity
---@param value number
function SetEntityLodDist(entity, value) end

---@param entity Entity
---@param forwardX number
---@param forwardY number
---@param forwardZ number
---@param rightX number
---@param rightY number
---@param rightZ number
---@param upX number
---@param upY number
---@param upZ number
---@param atX number
---@param atY number
---@param atZ number
function SetEntityMatrix(entity, forwardX, forwardY, forwardZ, rightX, rightY, rightZ, upX, upY, upZ, atX, atY, atZ) end

---@param entity Entity
---@param value number
function SetEntityMaxHealth(entity, value) end

---@param entity Entity
---@param speed number
function SetEntityMaxSpeed(entity, speed) end

---@param entity Entity
---@param toggle boolean
function SetEntityMotionBlur(entity, toggle) end

---@param entity1 number
---@param entity2 number
---@param thisFrameOnly boolean
function SetEntityNoCollisionEntity(entity1, entity2, thisFrameOnly) end

---@param entity1 number
---@param entity2 number
function SetEntityNoCollisionWithNetworkedEntity(entity1, entity2) end

---@param entity Entity
---@param toggle boolean
function SetEntityOnlyDamagedByPlayer(entity, toggle) end

---@param entity Entity
---@param p1 boolean
---@param relationshipHash string|Hash
function SetEntityOnlyDamagedByRelationshipGroup(entity, p1, relationshipHash) end

---@param entity Entity
---@param orphanMode number
function SetEntityOrphanMode(entity, orphanMode) end

---@param entity Entity
---@param toggle boolean
function SetEntityProofUnk(entity, toggle) end

---@param entity Entity
---@param bulletProof boolean
---@param fireProof boolean
---@param explosionProof boolean
---@param collisionProof boolean
---@param meleeProof boolean
---@param steamProof boolean
---@param p7 boolean
---@param drownProof boolean
function SetEntityProofs(entity, bulletProof, fireProof, explosionProof, collisionProof, meleeProof, steamProof, p7, drownProof) end

---@param entity Entity
---@param x number
---@param y number
---@param z number
---@param w number
function SetEntityQuaternion(entity, x, y, z, w) end

---@param entity Entity
---@param toggle boolean
function SetEntityRecordsCollisions(entity, toggle) end

---@param entity Entity
---@param toggle boolean
function SetEntityRegister(entity, toggle) end

---@param entity Entity
---@param allow boolean
function SetEntityRemoteSyncedScenesAllowed(entity, allow) end

---@param entity Entity
---@param toggle boolean
function SetEntityRenderScorched(entity, toggle) end

---@param entity Entity
---@param toggle boolean
function SetEntityRequiresMoreExpensiveRiverCheck(entity, toggle) end

---@param entity Entity
---@param pitch number
---@param roll number
---@param yaw number
---@param rotationOrder number
---@param bDeadCheck boolean
function SetEntityRotation(entity, pitch, roll, yaw, rotationOrder, bDeadCheck) end

---@param entity Entity
---@param bucket number
function SetEntityRoutingBucket(entity, bucket) end

---@param entity Entity
---@param toggle boolean
function SetEntitySomething(entity, toggle) end

---@param entity Entity
---@param state number
function SetEntityTrafficlightOverride(entity, state) end

---@param entity Entity
---@param x number
---@param y number
---@param z number
function SetEntityVelocity(entity, x, y, z) end

---@param entity Entity
---@param toggle boolean
---@param unk boolean
function SetEntityVisible(entity, toggle, unk) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
function SetEntityVisibleInCutscene(p0, p1, p2) end

---@param player Player
---@param toggle boolean
function SetEveryoneIgnorePlayer(player, toggle) end

---@param ped Ped
---@return number
function SetExclusivePhoneRelationships(ped) end

---@param scenarioGroup string
function SetExclusiveScenarioGroup(scenarioGroup) end

---@param player Player
function SetExplosiveAmmoThisFrame(player) end

---@param player Player
function SetExplosiveMeleeThisFrame(player) end

---@param modifierName string
function SetExtraTimecycleModifier(modifierName) end

---@param phase number
function SetExtraTimecycleModifierStrength(phase) end

---@param ped Ped
---@param animDict string
function SetFacialClipsetOverride(ped, animDict) end

---@param ped Ped
---@param animName string
---@param animDict string
function SetFacialIdleAnimOverride(ped, animName, animDict) end

---@param toggle boolean
function SetFadeInAfterDeathArrest(toggle) end

---@param toggle boolean
function SetFadeInAfterLoad(toggle) end

---@param toggle boolean
function SetFadeOutAfterArrest(toggle) end

---@param toggle boolean
function SetFadeOutAfterDeath(toggle) end

---@param x number
---@param y number
function SetFakePausemapPlayerPositionThisFrame(x, y) end

---@param fakeWantedLevel number
function SetFakeWantedLevel(fakeWantedLevel) end

---@param multiplier number
function SetFallDamageLandOnFootMultiplier(multiplier) end

---@param multiplier number
function SetFallDamageMultiplier(multiplier) end

---@param toggle boolean
function SetFarDrawVehicles(toggle) end

---@param toggle boolean
function SetFarShadowsSuppressed(toggle) end

---@param player Player
function SetFireAmmoThisFrame(player) end

---@param p0 number
function SetFireSpreadRate(p0) end

---@param distance number
function SetFirstPersonAimCamNearClipThisUpdate(distance) end

---@param zoomFactor number
function SetFirstPersonAimCamZoomFactor(zoomFactor) end

---@param distance number
function SetFirstPersonCamNearClip(distance) end

---@param minAngle number
---@param maxAngle number
function SetFirstPersonCamPitchRange(minAngle, maxAngle) end

---@param p0 number
---@param p1 number
---@param fadeIn number
---@param duration number
---@param fadeOut number
function SetFlash(p0, p1, fadeIn, duration, fadeOut) end

---@param ped Ped
---@param toggle boolean
function SetFlashLightEnabled(ped, toggle) end

---@param distance number
---@return number
function SetFlashLightFadeDistance(distance) end

---@param state boolean
function SetFlashLightKeepOnWhileMoving(state) end

---@param hudIndex number
---@param x number
---@param y number
function SetFloatingHelpTextScreenPosition(hudIndex, x, y) end

---@param hudIndex number
---@param style number
---@param hudColor number
---@param alpha number
---@param arrowPosition number
---@param boxOffset number
function SetFloatingHelpTextStyle(hudIndex, style, hudColor, alpha, arrowPosition, boxOffset) end

---@param hudIndex number
---@param entity Entity
---@param offsetX number
---@param offsetY number
function SetFloatingHelpTextToEntity(hudIndex, entity, offsetX, offsetY) end

---@param hudIndex number
---@param x number
---@param y number
---@param z number
function SetFloatingHelpTextWorldPosition(hudIndex, x, y, z) end

---@param cam Cam
---@param x number
---@param y number
---@param z number
function SetFlyCamCoordAndConstrain(cam, x, y, z) end

---@param cam Cam
---@param p1 number
---@param p2 number
---@param p3 number
function SetFlyCamHorizontalResponse(cam, p1, p2, p3) end

---@param cam Cam
---@param height number
function SetFlyCamMaxHeight(cam, height) end

---@param cam Cam
---@param p1 number
---@param p2 number
---@param p3 number
function SetFlyCamVerticalSpeedMultiplier(cam, p1, p2, p3) end

---@param vehMinSpeed number
---@param unkMinSpeed number
---@param unkModifier number
---@param minDamage number
---@return boolean
function SetFlyThroughWindscreenParams(vehMinSpeed, unkMinSpeed, unkModifier, minDamage) end

---@param x number
---@param y number
---@param z number
---@param offsetX number
---@param offsetY number
---@param offsetZ number
function SetFocusArea(x, y, z, offsetX, offsetY, offsetZ) end

---@param entity Entity
function SetFocusEntity(entity) end

---@param x number
---@param y number
---@param z number
---@param offsetX number
---@param offsetY number
---@param offsetZ number
function SetFocusPosAndVel(x, y, z, offsetX, offsetY, offsetZ) end

---@param state boolean
function SetFogVolumeRenderDisabled(state) end

---@param camName string
---@param easeTime number
---@return boolean
function SetFollowPedCamCutsceneChat(camName, easeTime) end

---@param camName string
---@param easeTime number
---@return boolean
function SetFollowPedCamThisUpdate(camName, easeTime) end

---@param viewMode number
function SetFollowPedCamViewMode(viewMode) end

---@param seatIndex number
function SetFollowTurretSeatCam(seatIndex) end

---@param viewMode number
function SetFollowVehicleCamViewMode(viewMode) end

---@param zoomLevel number
function SetFollowVehicleCamZoomLevel(zoomLevel) end

---@param ped Ped
---@param toggle boolean
function SetForceFootstepUpdate(ped, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetForceHdVehicle(vehicle, toggle) end

---@param boat number
---@param toggle boolean
function SetForceLowLodAnchorMode(boat, toggle) end

---@param x number
---@param y number
---@param z number
---@param p3 number
function SetForceObjectThisFrame(x, y, z, p3) end

---@param toggle boolean
function SetForcePedFootstepsTracks(toggle) end

---@param player Player
function SetForcePlayerToJump(player) end

---@param ped Ped
---@param p1 boolean
---@param _type number
---@param p3 number
function SetForceStepType(ped, p1, _type, p3) end

---@param toggle boolean
function SetForceVehicleTrails(toggle) end

---@param boat number
---@param toggle boolean
function SetForcedBoatLocationWhenAnchored(boat, toggle) end

---@param vehicle Vehicle
---@param height number
function SetForkliftForkHeight(vehicle, height) end

---@param active boolean
function SetFrontendActive(active) end

---@param active boolean
function SetFrontendRadioActive(active) end

---@param toggle boolean
function SetFrozenRenderingDisabled(toggle) end

---@param multiplier number
function SetFuelConsumptionRateMultiplier(multiplier) end

---@param state boolean
function SetFuelConsumptionState(state) end

---@param toggle boolean
function SetGamePaused(toggle) end

---@param toggle boolean
function SetGamePausesForStreaming(toggle) end

---@param gametypeName string
function SetGameType(gametypeName) end

---@param ped Ped
function SetGameplayCamFollowPedThisUpdate(ped) end

---@param camName string
function SetGameplayCamHash(camName) end

---@param pitch number
function SetGameplayCamRawPitch(pitch) end

---@param yaw number
function SetGameplayCamRawYaw(yaw) end

---@param heading number
function SetGameplayCamRelativeHeading(heading) end

---@param angle number
---@param scalingFactor number
function SetGameplayCamRelativePitch(angle, scalingFactor) end

---@param roll number
---@param pitch number
---@param yaw number
function SetGameplayCamRelativeRotation(roll, pitch, yaw) end

---@param amplitude number
function SetGameplayCamShakeAmplitude(amplitude) end

---@param vehicleName string
function SetGameplayCamVehicleCamera(vehicleName) end

---@param vehicleModel string|Hash
function SetGameplayCamVehicleCameraName(vehicleModel) end

---@param x number
---@param y number
---@param z number
---@param duration number
---@param blendOutDuration number
---@param blendInDuration number
---@param unk number
function SetGameplayCoordHint(x, y, z, duration, blendOutDuration, blendInDuration, unk) end

---@param entity Entity
---@param xOffset number
---@param yOffset number
---@param zOffset number
---@param p4 boolean
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 number
function SetGameplayEntityHint(entity, xOffset, yOffset, zOffset, p4, p5, p6, p7, p8) end

---@param value number
function SetGameplayHintAngle(value) end

---@param toggle boolean
function SetGameplayHintAnimCloseup(toggle) end

---@param xOffset number
function SetGameplayHintAnimOffsetx(xOffset) end

---@param yOffset number
function SetGameplayHintAnimOffsety(yOffset) end

---@param value number
function SetGameplayHintAnimOffsetz(value) end

---@param value number
function SetGameplayHintBaseOrbitPitchOffset(value) end

---@param value number
function SetGameplayHintFollowDistanceScalar(value) end

---@param FOV number
function SetGameplayHintFov(FOV) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 boolean
---@param p5 number
---@param p6 number
---@param p7 number
function SetGameplayObjectHint(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 number
---@param x1 number
---@param y1 number
---@param z1 number
---@param p4 boolean
---@param duration number
---@param blendOutDuration number
---@param blendInDuration number
function SetGameplayPedHint(p0, x1, y1, z1, p4, duration, blendOutDuration, blendInDuration) end

---@param vehicle Vehicle
---@param offsetX number
---@param offsetY number
---@param offsetZ number
---@param p4 boolean
---@param time number
---@param easeInTime number
---@param easeOutTime number
function SetGameplayVehicleHint(vehicle, offsetX, offsetY, offsetZ, p4, time, easeInTime, easeOutTime) end

---@param toggle boolean
function SetGarbageTrucks(toggle) end

---@param alpha number
function SetGhostedEntityAlpha(alpha) end

---@param height number
function SetGlobalMinBirdFlightHeight(height) end

---@param massMul number
function SetGlobalPassengerMassMultiplier(massMul) end

---@param signalLevel number
function SetGlobalRadioSignalLevel(signalLevel) end
