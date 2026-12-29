---@meta

---@param ped Ped
---@param index number
function SetPedEyeColor(ped, index) end

---@param ped Ped
---@param index number
---@param scale number
function SetPedFaceFeature(ped, index, scale) end

---@param ped Ped
---@param collection string|Hash
---@param overlay string|Hash
function SetPedFacialDecoration(ped, collection, overlay) end

---@param ped Ped
---@param patternHash string|Hash
function SetPedFiringPattern(ped, patternHash) end

---@param ped Ped
---@param attributeFlags number
---@param enable boolean
function SetPedFleeAttributes(ped, attributeFlags, enable) end

---@param ped Ped
---@param gadgetHash string|Hash
---@param p2 boolean
function SetPedGadget(ped, gadgetHash, p2) end

---@param ped Ped
---@param toggle boolean
function SetPedGeneratesDeadBodyEvents(ped, toggle) end

---@param ped Ped
---@param animGroupGesture string
function SetPedGestureGroup(ped, animGroupGesture) end

---@param ped Ped
---@param toggle boolean
function SetPedGetOutUpsideDownVehicle(ped, toggle) end

---@param ped Ped
---@param toggle boolean
function SetPedGravity(ped, toggle) end

---@param ped Ped
---@param index number
function SetPedGroupMemberPassengerIndex(ped, index) end

---@param ped Ped
---@param colorID number
---@param highlightColorID number
function SetPedHairColor(ped, colorID, highlightColorID) end

---@param ped Ped
---@param colorID number
---@param highlightColorID number
function SetPedHairTint(ped, colorID, highlightColorID) end

---@param ped Ped
---@param hasCone boolean
function SetPedHasAiBlip(ped, hasCone) end

---@param ped Ped
---@param hasCone boolean
---@param color number
function SetPedHasAiBlipWithColor(ped, hasCone, color) end

---@param ped Ped
---@param shapeFirstID number
---@param shapeSecondID number
---@param shapeThirdID number
---@param skinFirstID number
---@param skinSecondID number
---@param skinThirdID number
---@param shapeMix number
---@param skinMix number
---@param thirdMix number
---@param isParent boolean
function SetPedHeadBlendData(ped, shapeFirstID, shapeSecondID, shapeThirdID, skinFirstID, skinSecondID, skinThirdID, shapeMix, skinMix, thirdMix, isParent) end

---@param ped Ped
---@param overlayID number
---@param index number
---@param opacity number
function SetPedHeadOverlay(ped, overlayID, index, opacity) end

---@param ped Ped
---@param overlayID number
---@param colorType number
---@param colorID number
---@param secondColorID number
function SetPedHeadOverlayColor(ped, overlayID, colorType, colorID, secondColorID) end

---@param ped Ped
---@param value number
function SetPedHearingRange(ped, value) end

---@param ped Ped
---@param heatScale number
function SetPedHeatscaleOverride(ped, heatScale) end

---@param ped Ped
---@param bEnable boolean
function SetPedHelmet(ped, bEnable) end

---@param ped Ped
---@param helmetFlag number
function SetPedHelmetFlag(ped, helmetFlag) end

---@param ped Ped
---@param propIndex number
function SetPedHelmetPropIndex(ped, propIndex) end

---@param ped Ped
---@param textureIndex number
function SetPedHelmetTextureIndex(ped, textureIndex) end

---@param ped Ped
---@param p1 boolean
---@param p2 number
---@param p3 number
function SetPedHelmetUnk(ped, p1, p2, p3) end

---@param ped Ped
---@param toggle boolean
function SetPedHighlyPerceptive(ped, toggle) end

---@param ped Ped
---@param value number
function SetPedIdRange(ped, value) end

---@param ped Ped
---@param intensity number
function SetPedIlluminatedClothingGlowIntensity(ped, intensity) end

---@param ped Ped
---@param context string|Hash
function SetPedInVehicleContext(ped, context) end

---@param ped Ped
function SetPedIncreasedAvoidanceRadius(ped) end

---@param ped Ped
---@param toggle boolean
---@param weaponHash string|Hash
function SetPedInfiniteAmmo(ped, toggle, weaponHash) end

---@param ped Ped
---@param toggle boolean
function SetPedInfiniteAmmoClip(ped, toggle) end

---@param ped Ped
---@param vehicle Vehicle
---@param seatIndex number
function SetPedIntoVehicle(ped, vehicle, seatIndex) end

---@param ped Ped
---@param toggle boolean
function SetPedIsDrunk(ped, toggle) end

---@param ped Ped
---@param toggle boolean
function SetPedKeepTask(ped, toggle) end

---@param ped Ped
---@param mode number
function SetPedLegIkMode(ped, mode) end

---@param ped Ped
---@param multiplier number
function SetPedLodMultiplier(ped, multiplier) end

---@param ped Ped
---@param value number
function SetPedMaxHealth(ped, value) end

---@param ped Ped
---@param value number
function SetPedMaxMoveBlendRatio(ped, value) end

---@param ped Ped
---@param value number
function SetPedMaxTimeInWater(ped, value) end

---@param ped Ped
---@param value number
function SetPedMaxTimeUnderwater(ped, value) end

---@param primaryCount number
---@param secondaryCount number
---@param populationPedCount number
function SetPedMeleeCombatLimits(primaryCount, secondaryCount, populationPedCount) end

---@param ped Ped
---@param minTimeInMs number
function SetPedMinGroundTimeForStungun(ped, minTimeInMs) end

---@param ped Ped
---@param value number
function SetPedMinMoveBlendRatio(ped, value) end

---@param modelHash string|Hash
---@param configName string
function SetPedModelHealthConfig(modelHash, configName) end

---@param model string|Hash
---@param toggle boolean
function SetPedModelIsSuppressed(model, toggle) end

---@param modelHash string|Hash
---@param personalityHash string|Hash
function SetPedModelPersonality(modelHash, personalityHash) end

---@param ped Ped
---@param amount number
function SetPedMoney(ped, amount) end

---@param ped Ped
---@param toggle boolean
function SetPedMotionBlur(ped, toggle) end

---@param ped Ped
function SetPedMoveAnimsBlendOut(ped) end

---@param ped Ped
---@param value number
function SetPedMoveRateOverride(ped, value) end

---@param ped Ped
---@param clipSet string
---@param transitionSpeed number
function SetPedMovementClipset(ped, clipSet, transitionSpeed) end

---@param ped Ped
function SetPedMute(ped) end

---@param ped Ped
---@param name string
function SetPedNameDebug(ped, name) end

---@param ped Ped
---@param toggle boolean
function SetPedNeverLeavesGroup(ped, toggle) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
function SetPedNonCreationArea(x1, y1, z1, x2, y2, z2) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@return number
function SetPedPanicExitScenario(ped, x, y, z) end

---@param ped Ped
---@param tintIndex number
function SetPedParachuteTintIndex(ped, tintIndex) end

---@param ped Ped
---@param avoidFire boolean
function SetPedPathAvoidFire(ped, avoidFire) end

---@param ped Ped
---@param Toggle boolean
function SetPedPathCanDropFromHeight(ped, Toggle) end

---@param ped Ped
---@param Toggle boolean
function SetPedPathCanUseClimbovers(ped, Toggle) end

---@param ped Ped
---@param Toggle boolean
function SetPedPathCanUseLadders(ped, Toggle) end

---@param ped Ped
---@param modifier number
function SetPedPathClimbCostModifier(ped, modifier) end

---@param ped Ped
---@param mayEnterWater boolean
function SetPedPathMayEnterWater(ped, mayEnterWater) end

---@param ped Ped
---@param avoidWater boolean
function SetPedPathPreferToAvoidWater(ped, avoidWater) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
function SetPedPathsBackToOriginal(p0, p1, p2, p3, p4, p5) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param unknown boolean
function SetPedPathsInArea(x1, y1, z1, x2, y2, z2, unknown) end

---@param ped Ped
---@param mayEnterWater boolean
function SetPedPathsWidthPlant(ped, mayEnterWater) end

---@param ped Ped
---@param index number
function SetPedPhonePaletteIdx(ped, index) end

---@param ped Ped
---@param pinned boolean
---@param i number
---@return number
function SetPedPinnedDown(ped, pinned, i) end

---@param ped Ped
---@param toggle boolean
function SetPedPlaysHeadOnHornAnimWhenDiesInVehicle(ped, toggle) end

---@param budgetLevel number
function SetPedPopulationBudget(budgetLevel) end

---@param ped Ped
---@param itemSet number
function SetPedPreferredCoverSet(ped, itemSet) end

---@param ped Ped
---@param componentId number
---@param drawableId number
---@param textureId number
---@return boolean
function SetPedPreloadPropData(ped, componentId, drawableId, textureId) end

---@param ped Ped
---@param slot number
---@param drawableId number
---@param textureId number
---@return number
function SetPedPreloadVariationData(ped, slot, drawableId, textureId) end

---@param ped Ped
---@param lookAt number
function SetPedPrimaryLookat(ped, lookAt) end

---@param ped Ped
---@param componentId number
---@param drawableId number
---@param textureId number
---@param attach boolean
function SetPedPropIndex(ped, componentId, drawableId, textureId, attach) end

---@param ped Ped
---@param pedRace number
---@param pvgHash number
function SetPedRaceAndVoiceGroup(ped, pedRace, pvgHash) end

---@param ped Ped
---@param flags number
function SetPedRagdollBlockingFlags(ped, flags) end

---@param ped Ped
function SetPedRagdollForceFall(ped) end

---@param ped Ped
---@param toggle boolean
function SetPedRagdollOnCollision(ped, toggle) end

---@param ped Ped
---@param p1 number
function SetPedRandomComponentVariation(ped, p1) end

---@param ped Ped
function SetPedRandomProps(ped) end

---@param ped Ped
---@param hash string|Hash
function SetPedRelationshipGroupDefaultHash(ped, hash) end

---@param ped Ped
---@param hash string|Hash
function SetPedRelationshipGroupHash(ped, hash) end

---@param ped Ped
---@param p1 number
function SetPedReserveParachuteTintIndex(ped, p1) end

---@param ped Ped
---@param flagId number
---@param doReset boolean
function SetPedResetFlag(ped, flagId, doReset) end

---@param ped Ped
function SetPedScream(ped) end

---@param ped Ped
function SetPedScubaGearVariation(ped) end

---@param ped Ped
---@param value number
function SetPedSeeingRange(ped, value) end

---@param ped Ped
---@param p1 number
---@return number
function SetPedShootOrdnanceWeapon(ped, p1) end

---@param ped Ped
---@param shootRate number
function SetPedShootRate(ped, shootRate) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param toggle boolean
function SetPedShootsAtCoord(ped, x, y, z, toggle) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@return boolean
function SetPedShouldPlayDirectedScenarioExit(ped, x, y, z) end

---@param ped Ped
---@param p1 number
---@param p2 number
---@param p3 number
---@return number
function SetPedShouldPlayFleeScenarioExit(ped, p1, p2, p3) end

---@param ped Ped
function SetPedShouldPlayImmediateScenarioExit(ped) end

---@param ped Ped
function SetPedShouldPlayNormalScenarioExit(ped) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param radius number
---@param p5 boolean
---@param p6 boolean
function SetPedSphereDefensiveArea(ped, x, y, z, radius, p5, p6) end

---@param ped Ped
---@param toggle boolean
function SetPedStayInVehicleWhenJacked(ped, toggle) end

---@param ped Ped
---@param p1 boolean
---@param action string
function SetPedStealthMovement(ped, p1, action) end

---@param ped Ped
---@param toggle boolean
function SetPedSteersAroundObjects(ped, toggle) end

---@param ped Ped
---@param toggle boolean
function SetPedSteersAroundPeds(ped, toggle) end

---@param ped Ped
---@param toggle boolean
function SetPedSteersAroundVehicles(ped, toggle) end

---@param ped Ped
---@param clipSet string
function SetPedStrafeClipset(ped, clipSet) end

---@param ped Ped
---@param toggle boolean
function SetPedSuffersCriticalHits(ped, toggle) end

---@param ped Ped
---@param toggle boolean
---@return boolean
function SetPedSurvivesBeingOutOfWater(ped, toggle) end

---@param ped Ped
---@param sweat number
function SetPedSweat(ped, sweat) end

---@param opponentPed number
function SetPedTalk(opponentPed) end

---@param ped Ped
---@param responseType number
function SetPedTargetLossResponse(ped, responseType) end

---@param vehicle Vehicle
---@param doorIndex number
---@param doorLockStatus number
function SetPedTargettableVehicleDestroy(vehicle, doorIndex, doorLockStatus) end

---@param ped Ped
---@param radius number
---@param maxFriends number
function SetPedToInformRespectedFriends(ped, radius, maxFriends) end

---@param ped Ped
---@param toggle boolean
function SetPedToLoadCover(ped, toggle) end

---@param ped Ped
---@param minTime number
---@param maxTime number
---@param ragdollType number
---@param bAbortIfInjured boolean
---@param bAbortIfDead boolean
---@param bForceScriptControl boolean
---@return boolean?
function SetPedToRagdoll(ped, minTime, maxTime, ragdollType, bAbortIfInjured, bAbortIfDead, bForceScriptControl) end

---@param ped Ped
---@param minTime number
---@param maxTime number
---@param nFallType number
---@param dirX number
---@param dirY number
---@param dirZ number
---@param fGroundHeight number
---@param grab1X number
---@param grab1Y number
---@param grab1Z number
---@param grab2X number
---@param grab2Y number
---@param grab2Z number
---@return boolean?
function SetPedToRagdollWithFall(ped, minTime, maxTime, nFallType, dirX, dirY, dirZ, fGroundHeight, grab1X, grab1Y, grab1Z, grab2X, grab2Y, grab2Z) end

---@param min number
---@param max number
function SetPedTurningThresholds(min, max) end

---@param ped Ped
---@param p1 boolean
---@param p2 number
---@param action string
function SetPedUsingActionMode(ped, p1, p2, action) end

---@param ped Ped
---@param vehicle Vehicle
---@param seatIndex number
---@param flags number
function SetPedVehicleForcedSeatUsage(ped, vehicle, seatIndex, flags) end

---@param ped Ped
---@param angle number
function SetPedVisualFieldCenterAngle(ped, angle) end

---@param ped Ped
---@param value number
function SetPedVisualFieldMaxAngle(ped, value) end

---@param ped Ped
---@param angle number
function SetPedVisualFieldMaxElevationAngle(ped, angle) end

---@param ped Ped
---@param value number
function SetPedVisualFieldMinAngle(ped, value) end

---@param ped Ped
---@param angle number
function SetPedVisualFieldMinElevationAngle(ped, angle) end

---@param ped Ped
---@param range number
function SetPedVisualFieldPeripheralRange(ped, range) end

---@param ped Ped
function SetPedVoiceFull(ped) end

---@param ped Ped
---@param voiceGroupHash string|Hash
function SetPedVoiceGroup(ped, voiceGroupHash) end

---@param ped Ped
---@param voiceGroupHash string|Hash
function SetPedVoiceGroupRace(ped, voiceGroupHash) end

---@param density number
---@param applyValue number
function SetPedWallaDensity(density, applyValue) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@return number
function SetPedWaypointRouteOffset(p0, p1, p2, p3) end
