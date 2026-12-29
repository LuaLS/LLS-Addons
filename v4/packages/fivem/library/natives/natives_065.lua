---@meta

---@param active boolean
function SetGpsActive(active) end

---@param toggle boolean
---@param radarThickness number
---@param mapThickness number
function SetGpsCustomRouteRender(toggle, radarThickness, mapThickness) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
function SetGpsDisabledZone(x1, y1, z1, x2, y2, z2) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param index number
function SetGpsDisabledZoneAtIndex(x1, y1, z1, x2, y2, z2, index) end

---@param p0 number
---@param p1 number
function SetGpsFlags(p0, p1) end

---@param toggle boolean
function SetGpsFlashes(toggle) end

---@param toggle boolean
function SetGpsMultiRouteRender(toggle) end

---@param level number
function SetGravityLevel(level) end

---@param groupId number
---@param formationType number
function SetGroupFormation(groupId, formationType) end

---@param groupId number
---@param p1 number
---@param p2 number
---@param p3 number
function SetGroupFormationSpacing(groupId, p1, p2, p3) end

---@param groupHandle number
---@param separationRange number
function SetGroupSeparationRange(groupHandle, separationRange) end

---@param toggle boolean
function SetHandleRockstarMessageViaScript(toggle) end

---@param vehicle string
---@param class_ string
---@param fieldName string
---@param value number
function SetHandlingField(vehicle, class_, fieldName, value) end

---@param vehicle string
---@param class_ string
---@param fieldName string
---@param value number
function SetHandlingFloat(vehicle, class_, fieldName, value) end

---@param vehicle string
---@param class_ string
---@param fieldName string
---@param value number
function SetHandlingInt(vehicle, class_, fieldName, value) end

---@param vehicle string
---@param class_ string
---@param fieldName string
function SetHandlingVector(vehicle, class_, fieldName) end

---@param value number
function SetHasContentUnlocksFlags(value) end

---@param x number
---@param y number
---@param z number
---@param radius number
function SetHdArea(x, y, z, radius) end

---@param ped Ped
---@param r number
---@param g number
---@param b number
---@param id number
function SetHeadBlendPaletteColor(ped, r, g, b, id) end

---@param configName string
---@param newValue number
function SetHealthConfigDefaultArmor(configName, newValue) end

---@param configName string
---@param newValue number
function SetHealthConfigDefaultEndurance(configName, newValue) end

---@param configName string
---@param newValue number
function SetHealthConfigDefaultHealth(configName, newValue) end

---@param configName string
---@param newValue number
function SetHealthConfigDogTakedownThreshold(configName, newValue) end

---@param configName string
---@param newValue number
function SetHealthConfigDyingThreshold(configName, newValue) end

---@param configName string
---@param newValue number
function SetHealthConfigFatiguedThreshold(configName, newValue) end

---@param configName string
---@param newValue number
function SetHealthConfigHurtThreshold(configName, newValue) end

---@param configName string
---@param newValue number
function SetHealthConfigInjuredThreshold(configName, newValue) end

---@param configName string
---@param newValue boolean
function SetHealthConfigInvincible(configName, newValue) end

---@param configName string
---@param newValue boolean
function SetHealthConfigMeleeFatalAttack(configName, newValue) end

---@param configName string
---@param newValue number
function SetHealthConfigWritheFromBulletThreshold(configName, newValue) end

---@param health number
---@param capacity number
---@param wasAdded boolean
function SetHealthHudDisplayValues(health, capacity, wasAdded) end

---@param vehicle Vehicle
function SetHeliBladesFullSpeed(vehicle) end

---@param vehicle Vehicle
---@param speed number
function SetHeliBladesSpeed(vehicle, speed) end

---@param vehicle Vehicle
---@param x number
---@param y number
---@param z number
function SetHeliCombatOffset(vehicle, x, y, z) end

---@param vehicle Vehicle
---@param health number
function SetHeliMainRotorHealth(vehicle, health) end

---@param helicopter number
---@param bResistToExplosion boolean
function SetHeliResistToExplosion(helicopter, bResistToExplosion) end

---@param heli number
---@param toggle boolean
function SetHeliTailBoomCanBreakOff(heli, toggle) end

---@param heli number
---@param toggle boolean
function SetHeliTailExplodeThrowDashboard(heli, toggle) end

---@param vehicle Vehicle
---@param health number
function SetHeliTailRotorHealth(vehicle, health) end

---@param vehicle Vehicle
---@param p1 number
function SetHeliTurbulenceScalar(vehicle, p1) end

---@param helicopter number
---@param multiplier number
function SetHelicopterRollPitchYawMult(helicopter, multiplier) end

---@param style number
---@param hudColor number
---@param alpha number
---@param p3 number
---@param p4 number
function SetHelpMessageTextStyle(style, hudColor, alpha, p3, p4) end

---@param p0 boolean
---@param p1 boolean
---@param nearplaneOut number
---@param nearplaneIn number
---@param farplaneOut number
---@param farplaneIn number
function SetHidofEnvBlurParams(p0, p1, nearplaneOut, nearplaneIn, farplaneOut, farplaneIn) end

---@param p0 boolean
---@param p1 boolean
---@param nearplaneOut number
---@param nearplaneIn number
---@param farplaneOut number
---@param farplaneIn number
function SetHidofOverride(p0, p1, nearplaneOut, nearplaneIn, farplaneOut, farplaneIn) end

---@param ped Ped
---@param duration number
---@param p2 number
---@param p3 number
function SetHighFallTask(ped, duration, p2, p3) end

---@param vehicle Vehicle
---@param toggle boolean
function SetHornEnabled(vehicle, toggle) end

---@param vehicle Vehicle
---@param time number
function SetHornPermanentlyOnTime(vehicle, time) end

---@param vehicle Vehicle
---@param ratio number
function SetHoverModeWingRatio(vehicle, ratio) end

---@param player Player
---@param toggle boolean
function SetHudAnimStopLevel(player, toggle) end

---@param hudColorIndex number
---@param r number
---@param g number
---@param b number
---@param a number
function SetHudColour(hudColorIndex, r, g, b, a) end

---@param hudColorIndex number
---@param hudColorIndex2 number
function SetHudColoursSwitch(hudColorIndex, hudColorIndex2) end

---@param id number
---@param horizontalAlign number
---@param verticalAlign number
function SetHudComponentAlign(id, horizontalAlign, verticalAlign) end

---@param id number
---@param x number
---@param y number
function SetHudComponentPosition(id, x, y) end

---@param id number
---@param x number
---@param y number
function SetHudComponentSize(id, x, y) end

---@param vehicle Vehicle
---@param toggle boolean
function SetHydraulicRaised(vehicle, toggle) end

---@param vehicle Vehicle
---@param wheelId number
---@param value number
function SetHydraulicState(vehicle, wheelId, value) end

---@param vehicle Vehicle
---@param state number
function SetHydraulicWheelState(vehicle, state) end

---@param vehicle Vehicle
---@param wheelId number
---@param state number
---@param value number
---@param p4 number
function SetHydraulicWheelStateTransition(vehicle, wheelId, state, value, p4) end

---@param vehicle Vehicle
---@param wheelId number
---@param value number
function SetHydraulicWheelValue(vehicle, wheelId, value) end

---@param player Player
---@param toggle boolean
function SetIgnoreLowPriorityShockingEvents(player, toggle) end

---@param toggle boolean
function SetIgnoreNoGpsFlag(toggle) end

---@param toggle boolean
function SetIgnoreSecondaryRouteNodes(toggle) end

---@param ped Ped
---@param ikIndex number
---@param entityLookAt number
---@param boneLookAt number
---@param offsetX number
---@param offsetY number
---@param offsetZ number
---@param ikTargetFlags number
---@param blendInDuration number
---@param blendOutDuration number
function SetIkTarget(ped, ikIndex, entityLookAt, boneLookAt, offsetX, offsetY, offsetZ, ikTargetFlags, blendInDuration, blendOutDuration) end

---@param p0 number
---@param p1 number
function SetInVehicleCamStateThisUpdate(p0, p1) end

---@param incidentId number
---@param dispatchService number
---@param numUnits number
function SetIncidentRequestedUnits(incidentId, dispatchService, numUnits) end

---@param incidentId number
---@param p1 number
function SetIncidentUnk(incidentId, p1) end

---@param radioStation string
function SetInitialPlayerStation(radioStation) end

---@param padIndex number
---@param control number
function SetInputExclusive(padIndex, control) end

---@param flag number
function SetInstancePriorityHint(flag) end

---@param toggle number
function SetInstancePriorityMode(toggle) end

---@param interiorID number
---@param toggle boolean
function SetInteriorActive(interiorID, toggle) end

---@param interior number
---@param entitySetName string
---@param color number
function SetInteriorEntitySetColor(interior, entitySetName, color) end

---@param interiorId number
---@param portalIndex number
---@param cornerIndex number
---@param posX number
---@param posY number
---@param posZ number
function SetInteriorPortalCornerPosition(interiorId, portalIndex, cornerIndex, posX, posY, posZ) end

---@param interiorId number
---@param portalIndex number
---@param entityIndex number
---@param flag number
function SetInteriorPortalEntityFlag(interiorId, portalIndex, entityIndex, flag) end

---@param interiorId number
---@param portalIndex number
---@param flag number
function SetInteriorPortalFlag(interiorId, portalIndex, flag) end

---@param interiorId number
---@param portalIndex number
---@param roomFrom number
function SetInteriorPortalRoomFrom(interiorId, portalIndex, roomFrom) end

---@param interiorId number
---@param portalIndex number
---@param roomTo number
function SetInteriorPortalRoomTo(interiorId, portalIndex, roomTo) end

---@param probeLength number
function SetInteriorProbeLength(probeLength) end

---@param interior number
---@param entitySetName string
---@param color number
function SetInteriorPropColor(interior, entitySetName, color) end

---@param interiorId number
---@param roomIndex number
---@param bbMinX number
---@param bbMinY number
---@param bbMinZ number
---@param bbMaxX number
---@param bbMaxY number
---@param bbMaxZ number
function SetInteriorRoomExtents(interiorId, roomIndex, bbMinX, bbMinY, bbMinZ, bbMaxX, bbMaxY, bbMaxZ) end

---@param interiorId number
---@param roomIndex number
---@param flag number
function SetInteriorRoomFlag(interiorId, roomIndex, flag) end

---@param interiorId number
---@param roomIndex number
---@param timecycleHash number
function SetInteriorRoomTimecycle(interiorId, roomIndex, timecycleHash) end

---@param toggle boolean
function SetInteriorZoomLevelDecreased(toggle) end

---@param toggle boolean
function SetInteriorZoomLevelIncreased(toggle) end

---@param toggle boolean
function SetIsInTournament(toggle) end

---@param islandName string
---@param toggle boolean
function SetIslandEnabled(islandName, toggle) end

---@param islandName string
---@param toggle boolean
function SetIslandHopperEnabled(islandName, toggle) end

---@param hide boolean
function SetKeyMappingHideResources(hide) end

---@param height number
function SetKillFallHeight(height) end

---@param vehicle Vehicle
function SetLastDrivenVehicle(vehicle) end

---@param toggle boolean
function SetLaunchControlEnabled(toggle) end

---@param alpha number
function SetLightAlpha(alpha) end

---@param intensity number
---@param radius number
---@param bias number
---@param intensity2 number
function SetLightAo(intensity, radius, bias, intensity2) end

---@param size number
function SetLightCapsuleSize(size) end

---@param x number
---@param y number
---@param width number
---@param height number
function SetLightClipRect(x, y, width, height) end

---@param r number
---@param g number
---@param b number
function SetLightColor(r, g, b) end

---@param innerConeAngle number
---@param outerConeAngle number
function SetLightCone(innerConeAngle, outerConeAngle) end

---@param x number
---@param y number
---@param z number
function SetLightCoords(x, y, z) end

---@param xDir number
---@param yDir number
---@param zDir number
---@param xTanDir number
---@param yTanDir number
---@param zTanDir number
function SetLightDirection(xDir, yDir, zDir, xTanDir, yTanDir, zTanDir) end

---@param extraFlags number
function SetLightExtraflags(extraFlags) end

---@param fadeDistance number
function SetLightFadeDistance(fadeDistance) end

---@param falloff number
function SetLightFalloff(falloff) end

---@param flags number
function SetLightFlags(flags) end

---@param intensity number
---@param range number
function SetLightHeadlight(intensity, range) end

---@param intensity number
function SetLightIntensity(intensity) end

---@param interiorId number
---@param isPortal boolean
---@param roomIndex number
function SetLightInterior(interiorId, isPortal, roomIndex) end

---@param x number
---@param y number
---@param z number
---@param w number
function SetLightPlane(x, y, z, w) end

---@param radius number
function SetLightRadius(radius) end

---@param shadowFlags number
---@param shadowDistance number
---@param shadowFade number
---@param shadowDepthBiasScale number
function SetLightShadowDetails(shadowFlags, shadowDistance, shadowFade, shadowDepthBiasScale) end

---@param fadeDistance number
function SetLightShadowFadeDistance(fadeDistance) end

---@param fadeDistance number
function SetLightSpecularFadeDistance(fadeDistance) end

---@param textureDict string
---@param textureHash number
function SetLightTexture(textureDict, textureHash) end

---@param lightType number
function SetLightType(lightType) end

---@param volIntensity number
---@param volSizeScale number
---@param r number
---@param g number
---@param b number
---@param i number
---@param outerExponent number
function SetLightVolumeDetails(volIntensity, volSizeScale, r, g, b, i, outerExponent) end

---@param volumetricFadeDistance number
function SetLightVolumetricFadeDistance(volumetricFadeDistance) end

---@param distance number
function SetLightsCutoffDistanceTweak(distance) end

---@param _string string
function SetLoadingPromptTextEntry(_string) end

---@param toggle boolean
function SetLocalPlayerAsGhost(toggle) end

---@param p0 boolean
function SetLocalPlayerCanCollectPortablePickups(p0) end

---@param modelHash string|Hash
---@param toggle boolean
function SetLocalPlayerCanUsePickupsWithThisModel(modelHash, toggle) end

---@param p0 boolean
function SetLocalPlayerInvisibleLocally(p0) end

---@param p0 boolean
---@param p1 boolean
function SetLocalPlayerVisibleInCutscene(p0, p1) end

---@param p0 boolean
function SetLocalPlayerVisibleLocally(p0) end

---@param color number
function SetMainPlayerBlipColour(color) end

---@param manualShutdown boolean
function SetManualShutdownLoadingScreenNui(manualShutdown) end

---@param toggle boolean
function SetMapFullScreen(toggle) end

---@param mapName string
function SetMapName(mapName) end

---@param index number
---@param zoomScale number
---@param zoomSpeed number
---@param scrollSpeed number
---@param tilesX number
---@param tilesY number
function SetMapZoomDataLevel(index, zoomScale, zoomSpeed, scrollSpeed, tilesX, tilesY) end
