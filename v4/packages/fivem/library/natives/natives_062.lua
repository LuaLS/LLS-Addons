---@meta

---@param blip Blip
---@param posX number
---@param posY number
---@param posZ number
function SetBlipCoords(blip, posX, posY, posZ) end

---@param blip Blip
---@param toggle boolean
function SetBlipCrew(blip, toggle) end

---@param blip Blip
---@param displayId number
function SetBlipDisplay(blip, displayId) end

---@param blip Blip
---@param toggle boolean
function SetBlipDisplayIndicatorOnBlip(blip, toggle) end

---@param blip Blip
---@param opacity number
---@param duration number
function SetBlipFade(blip, opacity, duration) end

---@param blip Blip
---@param interval number
function SetBlipFlashInterval(blip, interval) end

---@param blip Blip
---@param duration number
function SetBlipFlashTimer(blip, duration) end

---@param blip Blip
---@param toggle boolean
function SetBlipFlashes(blip, toggle) end

---@param blip Blip
---@param toggle boolean
function SetBlipFlashesAlternate(blip, toggle) end

---@param blip Blip
---@param toggle boolean
function SetBlipFriend(blip, toggle) end

---@param blip Blip
---@param toggle boolean
function SetBlipFriendly(blip, toggle) end

---@param blip Blip
---@param toggle boolean
function SetBlipHiddenOnLegend(blip, toggle) end

---@param blip Blip
---@param toggle boolean
function SetBlipHighDetail(blip, toggle) end

---@param blip Blip
---@param gxtEntry string
function SetBlipNameFromTextFile(blip, gxtEntry) end

---@param blip Blip
---@param player Player
function SetBlipNameToPlayerName(blip, player) end

---@param blip Blip
---@param priority number
function SetBlipPriority(blip, priority) end

---@param blip Blip
---@param rotation number
function SetBlipRotation(blip, rotation) end

---@param blip Blip
---@param enabled boolean
function SetBlipRoute(blip, enabled) end

---@param blip Blip
---@param colour number
function SetBlipRouteColour(blip, colour) end

---@param blip Blip
---@param scale number
function SetBlipScale(blip, scale) end

---@param blip Blip
---@param xScale number
---@param yScale number
function SetBlipScaleTransformation(blip, xScale, yScale) end

---@param blip Blip
---@param r number
---@param g number
---@param b number
function SetBlipSecondaryColour(blip, r, g, b) end

---@param blip Blip
---@param toggle boolean
function SetBlipShowCone(blip, toggle) end

---@param blip Blip
---@param toggle boolean
function SetBlipShrink(blip, toggle) end

---@param blip Blip
---@param spriteId number
function SetBlipSprite(blip, spriteId) end

---@param blip Blip
---@param heading number
function SetBlipSquaredRotation(blip, heading) end

function SetBlockAmbientPedsFromDroppingWeaponsThisFrame() end

---@param ped Ped
---@param toggle boolean
function SetBlockingOfNonTemporaryEvents(ped, toggle) end

---@param boat number
---@param toggle boolean
function SetBoatAnchor(boat, toggle) end

---@param boat number
---@param value number
function SetBoatAnchorBuoyancyCoefficient(boat, value) end

---@param vehicle Vehicle
---@param ratio number
function SetBoatBoomPositionRatio(vehicle, ratio) end

---@param vehicle Vehicle
---@param p1 boolean
function SetBoatDisableAvoidance(vehicle, p1) end

---@param vehicle Vehicle
---@param toggle boolean
function SetBoatExplodesOnWreckedAction(vehicle, toggle) end

---@param boat number
---@param toggle boolean
function SetBoatFrozenWhenAnchored(boat, toggle) end

---@param vehicle Vehicle
function SetBoatIsSinking(vehicle) end

---@param boat number
---@param value number
function SetBoatLowLodAnchorDistance(boat, value) end

---@param boat number
---@param value number
function SetBoatMovementResistance(boat, value) end

---@param boat number
---@param toggle boolean
function SetBoatRemainsAnchoredWhilePlayerIsDriver(boat, toggle) end

---@param vehicle Vehicle
function SetBoatSinking(vehicle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetBoatSinksWhenWrecked(vehicle, toggle) end

---@param waterQuad number
---@param minX number
---@param minY number
---@param maxX number
---@param maxY number
---@return boolean
function SetCalmingQuadBounds(waterQuad, minX, minY, maxX, maxY) end

---@param calmingQuad number
---@param dampening number
---@return boolean
function SetCalmingQuadDampening(calmingQuad, dampening) end

---@param cam Cam
---@param active boolean
function SetCamActive(cam, active) end

---@param camTo number
---@param camFrom number
---@param duration number
---@param easeLocation number
---@param easeRotation number
function SetCamActiveWithInterp(camTo, camFrom, duration, easeLocation, easeRotation) end

---@param cam Cam
---@param toggle boolean
function SetCamAffectsAiming(cam, toggle) end

---@param cam Cam
---@param phase number
function SetCamAnimCurrentPhase(cam, phase) end

---@param cam Cam
---@param toggle boolean
function SetCamControlsMiniMapHeading(cam, toggle) end

---@param cam Cam
---@param posX number
---@param posY number
---@param posZ number
function SetCamCoord(cam, posX, posY, posZ) end

---@param camera number
---@param name string
function SetCamDebugName(camera, name) end

---@param camera number
---@param p1 number
function SetCamDofFnumberOfLens(camera, p1) end

---@param camera number
---@param multiplier number
function SetCamDofFocalLengthMultiplier(camera, multiplier) end

---@param camera number
---@param p1 number
function SetCamDofFocusDistanceBias(camera, p1) end

---@param camera number
---@param p1 number
function SetCamDofMaxNearInFocusDistance(camera, p1) end

---@param camera number
---@param p1 number
function SetCamDofMaxNearInFocusDistanceBlendLevel(camera, p1) end

---@param cam Cam
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
function SetCamDofPlanes(cam, p1, p2, p3, p4) end

---@param cam Cam
---@param dofStrength number
function SetCamDofStrength(cam, dofStrength) end

---@param p0 number
function SetCamEffect(p0) end

---@param cam Cam
---@param farClip number
function SetCamFarClip(cam, farClip) end

---@param cam Cam
---@param farDOF number
function SetCamFarDof(cam, farDOF) end

---@param cam Cam
---@param fieldOfView number
function SetCamFov(cam, fieldOfView) end

---@param cam Cam
---@param p1 boolean
function SetCamInheritRollVehicle(cam, p1) end

---@param cam Cam
---@param strength number
function SetCamMotionBlurStrength(cam, strength) end

---@param cam Cam
---@param nearClip number
function SetCamNearClip(cam, nearClip) end

---@param cam Cam
---@param nearDOF number
function SetCamNearDof(cam, nearDOF) end

---@param cam Cam
---@param posX number
---@param posY number
---@param posZ number
---@param rotX number
---@param rotY number
---@param rotZ number
---@param fieldOfView number
---@param transitionSpeed number
---@param p9 number
---@param p10 number
---@param rotationOrder number
function SetCamParams(cam, posX, posY, posZ, rotX, rotY, rotZ, fieldOfView, transitionSpeed, p9, p10, rotationOrder) end

---@param cam Cam
---@param rotX number
---@param rotY number
---@param rotZ number
---@param rotationOrder number
function SetCamRot(cam, rotX, rotY, rotZ, rotationOrder) end

---@param cam Cam
---@param amplitude number
function SetCamShakeAmplitude(cam, amplitude) end

---@param cam Cam
---@param timeDuration number
function SetCamSplineDuration(cam, timeDuration) end

---@param cam Cam
---@param p1 number
---@param p2 number
---@param p3 number
function SetCamSplineNodeEase(cam, p1, p2, p3) end

---@param cam Cam
---@param p1 number
---@param flags number
function SetCamSplineNodeExtraFlags(cam, p1, flags) end

---@param cam Cam
---@param p1 number
---@param scale number
function SetCamSplineNodeVelocityScale(cam, p1, scale) end

---@param cam Cam
---@param p1 number
function SetCamSplinePhase(cam, p1) end

---@param cam Cam
---@param smoothingStyle number
function SetCamSplineSmoothingStyle(cam, smoothingStyle) end

---@param cam Cam
---@param toggle boolean
function SetCamUseShallowDofMode(cam, toggle) end

---@param context number
---@param viewMode number
function SetCamViewModeForContext(context, viewMode) end

---@param vehicle Vehicle
---@param toggle boolean
function SetCamberedWheelsDisabled(vehicle, toggle) end

---@param toggle boolean
function SetCameraEndtime(toggle) end

---@param cam Cam
---@param height number
function SetCameraRange(cam, height) end

---@param ped Ped
---@param toggle boolean
---@param p2 boolean
function SetCanAttackFriendly(ped, toggle, p2) end

---@param entity Entity
---@param toggle boolean
function SetCanAutoVaultOnEntity(entity, toggle) end

---@param entity Entity
---@param toggle boolean
function SetCanClimbOnEntity(entity, toggle) end

---@param ped Ped
---@param toggle boolean
function SetCanPedEquipAllWeapons(ped, toggle) end

---@param ped Ped
---@param weaponHash string|Hash
---@param toggle boolean
function SetCanPedEquipWeapon(ped, weaponHash, toggle) end

---@param ped Ped
---@param weaponHash string|Hash
---@param toggle boolean
function SetCanPedSelectWeapon(ped, weaponHash, toggle) end

---@param vehicle Vehicle
---@param state boolean
function SetCanResprayVehicle(vehicle, state) end

---@param vehicle Vehicle
function SetCarBootOpen(vehicle) end

---@param multiplier number
function SetCarHighSpeedBumpSeverityMultiplier(multiplier) end

---@param cargobob number
---@param entity Entity
function SetCargobobExcludeFromPickupEntity(cargobob, entity) end

---@param cargobob number
---@param toggle boolean
function SetCargobobForceDontDetachVehicle(cargobob, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetCargobobHookCanAttach(vehicle, toggle) end

---@param cargobob number
---@param toggle boolean
function SetCargobobHookCanDetach(cargobob, toggle) end

---@param cargobob number
---@param length1 number
---@param length2 number
---@param state boolean
function SetCargobobHookPosition(cargobob, length1, length2, state) end

---@param cargobob number
---@param isActive boolean
function SetCargobobPickupMagnetActive(cargobob, isActive) end

---@param vehicle Vehicle
---@param p1 number
function SetCargobobPickupMagnetEffectRadius(vehicle, p1) end

---@param vehicle Vehicle
---@param p1 number
function SetCargobobPickupMagnetFalloff(vehicle, p1) end

---@param cargobob number
---@param p1 number
function SetCargobobPickupMagnetPullRopeLength(cargobob, p1) end

---@param cargobob number
---@param p1 number
function SetCargobobPickupMagnetPullStrength(cargobob, p1) end

---@param cargobob number
---@param p1 number
function SetCargobobPickupMagnetReducedFalloff(cargobob, p1) end

---@param cargobob number
---@param vehicle Vehicle
function SetCargobobPickupMagnetReducedStrength(cargobob, vehicle) end

---@param cargobob number
---@param strength number
function SetCargobobPickupMagnetStrength(cargobob, strength) end

---@param cargobob number
---@param p1 number
function SetCargobobPickupRopeDampingMultiplier(cargobob, p1) end

---@param vehicle Vehicle
---@param state number
function SetCargobobPickupRopeType(vehicle, state) end

---@param entity Entity
function SetCgAtBoundcenter(entity) end

---@param entity Entity
---@param x number
---@param y number
---@param z number
function SetCgoffset(entity, x, y, z) end

---@param checkpoint number
---@param nearHeight number
---@param farHeight number
---@param radius number
function SetCheckpointCylinderHeight(checkpoint, nearHeight, farHeight, radius) end

---@param checkpoint number
---@param height_multiplier number
function SetCheckpointIconHeight(checkpoint, height_multiplier) end

---@param checkpoint number
---@param red number
---@param green number
---@param blue number
---@param alpha number
function SetCheckpointIconRgba(checkpoint, red, green, blue, alpha) end

---@param checkpoint number
---@param scale number
function SetCheckpointIconScale(checkpoint, scale) end

---@param checkpoint number
---@param red number
---@param green number
---@param blue number
---@param alpha number
function SetCheckpointRgba(checkpoint, red, green, blue, alpha) end

---@param checkpoint number
---@param red number
---@param green number
---@param blue number
---@param alpha number
function SetCheckpointRgba2(checkpoint, red, green, blue, alpha) end

---@param checkpoint number
---@param height_multiplier number
function SetCheckpointScale(checkpoint, height_multiplier) end

---@param p0 boolean
function SetCinematicButtonActive(p0) end

---@param p0 number
function SetCinematicCamShakeAmplitude(p0) end

---@param toggle boolean
function SetCinematicModeActive(toggle) end

function SetCinematicNewsChannelActiveThisUpdate() end

---@param day number
---@param month number
---@param year number
function SetClockDate(day, month, year) end

---@param hour number
---@param minute number
---@param second number
function SetClockTime(hour, minute, second) end

---@param opacity number
function SetCloudHatOpacity(opacity) end

---@param name string
---@param transitionTime number
function SetCloudHatTransition(name, transitionTime) end

---@param overrideSettingsName string
function SetCloudSettingsOverride(overrideSettingsName) end

---@param opacity number
function SetCloudsAlpha(opacity) end

---@param hudColor number
function SetColourOfNextTextComponent(hudColor) end

---@param colShapeId number
---@param entityType number
---@param value boolean
function SetColshapeEntityType(colShapeId, entityType, value) end

---@param ped Ped
---@param combatType number
---@param p2 number
function SetCombatFloat(ped, combatType, p2) end

---@param padIndex number
---@param red number
---@param green number
---@param blue number
function SetControlGroupColor(padIndex, red, green, blue) end

---@param padIndex number
---@param red number
---@param green number
---@param blue number
function SetControlLightEffectColor(padIndex, red, green, blue) end

---@param padIndex number
---@param control number
---@param amount number
---@return boolean
function SetControlNormal(padIndex, control, amount) end

---@param varName string
---@param value string
function SetConvar(varName, value) end
