---@meta

---@param explosionType number
---@param x number
---@param y number
---@param z number
---@param radius number
---@return number
function GetEntityInsideExplosionSphere(explosionType, x, y, z, radius) end

---@param entity Entity
---@return number
function GetEntityLodDist(entity) end

---@param entity Entity
---@return boolean
---@return number
---@return number
function GetEntityMapdataOwner(entity) end

---@param entity Entity
---@return vector3
---@return vector3
---@return vector3
---@return vector3
function GetEntityMatrix(entity) end

---@param entity Entity
---@return number
function GetEntityMaxHealth(entity) end

---@param entity Entity
---@return Hash
function GetEntityModel(entity) end

---@param entity Entity
---@return number
function GetEntityOrphanMode(entity) end

---@param entity Entity
---@return number
function GetEntityPhysicsHeading(entity) end

---@param entity Entity
---@param modelHash string|Hash
---@return number
function GetEntityPickup(entity, modelHash) end

---@param entity Entity
---@return number
function GetEntityPitch(entity) end

---@param player Player
---@param entity? Entity
---@return boolean
---@return number
function GetEntityPlayerIsFreeAimingAt(player, entity) end

---@param entity Entity
---@return number
function GetEntityPopulationType(entity) end

---@param entity Entity
---@return boolean
---@return boolean
---@return boolean
---@return boolean
---@return boolean
---@return boolean
---@return boolean
---@return boolean
---@return boolean
function GetEntityProofs(entity) end

---@param entity Entity
---@return number
---@return number
---@return number
---@return number
function GetEntityQuaternion(entity) end

---@param entity Entity
---@return boolean
function GetEntityRemoteSyncedScenesAllowed(entity) end

---@param entity Entity
---@return number
function GetEntityRoll(entity) end

---@overload fun(entity: Entity): vector3
---@param entity Entity
---@param rotationOrder number
---@return vector3
function GetEntityRotation(entity, rotationOrder) end

---@param entity Entity
---@return vector3
function GetEntityRotationVelocity(entity) end

---@param entity Entity
---@return number
function GetEntityRoutingBucket(entity) end

---@overload fun(entity: Entity): string
---@param entity Entity
---@param script? number
---@return string
---@return number
function GetEntityScript(entity, script) end

---@param entity Entity
---@return number
function GetEntitySpeed(entity) end

---@param entity Entity
---@param relative boolean
---@return vector3
function GetEntitySpeedVector(entity, relative) end

---@param entity Entity
---@return number
function GetEntitySubmergedLevel(entity) end

---@param entity Entity
---@return number
function GetEntityType(entity) end

---@param entity Entity
---@return number
function GetEntityUprightValue(entity) end

---@param entity Entity
---@return vector3
function GetEntityVelocity(entity) end

---@param vehicle Vehicle
---@param doorIndex number
---@return vector3
function GetEntryPositionOfDoor(vehicle, doorIndex) end

---@param eventGroup number
---@param eventIndex number
---@return number
function GetEventAtIndex(eventGroup, eventIndex) end

---@param eventGroup number
---@param eventIndex number
---@param eventDataSize number
---@return boolean
---@return number
function GetEventData(eventGroup, eventIndex, eventDataSize) end

---@param eventGroup number
---@param eventIndex number
---@return boolean
function GetEventExists(eventGroup, eventIndex) end

---@param resource string
---@param key string
---@return number
function GetExternalKvpFloat(resource, key) end

---@param resource string
---@param key string
---@return number
function GetExternalKvpInt(resource, key) end

---@return boolean
function GetExtraContentPackHasBeenInstalled() end

---@return number
function GetExtraTimecycleModifierIndex() end

---@return number
function GetFakeWantedLevel() end

---@return number
function GetFallDamageLandOnFootMultiplier() end

---@return number
function GetFallDamageMultiplier() end

---@param labelName string
---@return string
function GetFilenameForAudioConversation(labelName) end

---@return vector3
function GetFinalRenderedCamCoord() end

---@return number
function GetFinalRenderedCamFarClip() end

---@return number
function GetFinalRenderedCamFarDof() end

---@return number
function GetFinalRenderedCamFov() end

---@return number
function GetFinalRenderedCamMotionBlurStrength() end

---@return number
function GetFinalRenderedCamNearClip() end

---@return number
function GetFinalRenderedCamNearDof() end

---@param rotationOrder number
---@return vector3
function GetFinalRenderedCamRot(rotationOrder) end

---@param player Player
---@return number
function GetFinalRenderedInWhenFriendlyFov(player) end

---@param player Player
---@param rotationOrder number
---@return vector3
function GetFinalRenderedInWhenFriendlyRot(player, rotationOrder) end

---@param blipSprite number
---@return number
function GetFirstBlipInfoId(blipSprite) end

---@param _type number
---@return number
function GetFirstParentIdForPedType(_type) end

---@return number
function GetFirstPersonAimCamZoomFactor() end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 number
---@return number
function GetFocusPedOnScreen(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

---@return number
function GetFollowPedCamViewMode() end

---@return number
function GetFollowPedCamZoomLevel() end

---@return number
function GetFollowVehicleCamViewMode() end

---@return number
function GetFollowVehicleCamZoomLevel() end

---@param componentHash string|Hash
---@param forcedComponentIndex number
---@return number
---@return number
---@return number
function GetForcedComponent(componentHash, forcedComponentIndex) end

---@param componentHash string|Hash
---@param forcedPropIndex number
---@return number
---@return number
---@return number
function GetForcedProp(componentHash, forcedPropIndex) end

---@return number
function GetFrameCount() end

---@return number
function GetFrameTime() end

---@param stackSize number
---@return number
function GetFreeStackSlotsCount(stackSize) end

---@return number
function GetFuelConsumptionRateMultiplier() end

---@return boolean
function GetFuelConsumptionState() end

---@return number
function GetGameBuildNumber() end

---@return string
function GetGameName() end

---@return string
function GetGameVersion() end

---@return vector3
function GetGameplayCamCoord() end

---@return vector3
function GetGameplayCamCoords() end

---@return number
function GetGameplayCamFarClip() end

---@return number
function GetGameplayCamFarClip_2() end

---@return number
function GetGameplayCamFarDof() end

---@return number
function GetGameplayCamFov() end

---@return number
function GetGameplayCamNearClip() end

---@return number
function GetGameplayCamNearDof() end

---@return number
function GetGameplayCamRelativeHeading() end

---@return number
function GetGameplayCamRelativePitch() end

---@param rotationOrder number
---@return vector3
function GetGameplayCamRot(rotationOrder) end

---@param rotationOrder number
---@return vector3
function GetGameplayCamRot_2(rotationOrder) end

---@return number
function GetGameplayCamZoom() end

---@param flagIndex number
---@return number
function GetGlobalActionscriptFlag(flagIndex) end

---@return string
function GetGlobalCharBuffer() end

---@return number
function GetGlobalPassengerMassMultiplier() end

---@return number
function GetGlobalWaterType() end

---@return boolean
function GetGpsBlipRouteFound() end

---@return number
function GetGpsBlipRouteLength() end

---@param bStartAtPlayerPos boolean
---@param fDistanceAlongRoute number
---@param slotType number
---@return boolean
---@return vector3
function GetGpsWaypointRouteEnd(bStartAtPlayerPos, fDistanceAlongRoute, slotType) end

---@param x number
---@param y number
---@param z number
---@return boolean
---@return number
---@return vector3
function GetGroundZAndNormalFor_3dCoord(x, y, z) end

---@param x number
---@param y number
---@param z number
---@return boolean
---@return number
---@return vector3
function GetGroundZCoordWithOffsets(x, y, z) end

---@param x number
---@param y number
---@param z number
---@param waterAsGround boolean
---@return boolean
---@return number
function GetGroundZExcludingObjectsFor_3dCoord(x, y, z, waterAsGround) end

---@param x number
---@param y number
---@param z number
---@param includeWater boolean
---@return boolean
---@return number
function GetGroundZFor_3dCoord(x, y, z, includeWater) end

---@param x number
---@param y number
---@param z number
---@param waterAsGround boolean
---@return boolean
---@return number
function GetGroundZFor_3dCoord_2(x, y, z, waterAsGround) end

---@param groupID number
---@return number
---@return number
function GetGroupSize(groupID) end

---@param hairColorIndex number
---@return number
---@return number
---@return number
function GetHairRgbColor(hairColorIndex) end

---@param vehicle Vehicle
---@return boolean
function GetHasLowerableWheels(vehicle) end

---@param object Object
---@return boolean
function GetHasObjectFragInst(object) end

---@param vehicle Vehicle
---@return boolean
function GetHasRetractableWheels(vehicle) end

---@param vehicle Vehicle
---@return boolean
function GetHasRocketBoost(vehicle) end

---@param entity Entity
---@param componentId number
---@param drawableVariant number
---@param textureVariant number
---@return number
function GetHashNameForComponent(entity, componentId, drawableVariant, textureVariant) end

---@param entity Entity
---@param componentId number
---@param propIndex number
---@param propTextureIndex number
---@return number
function GetHashNameForProp(entity, componentId, propIndex, propTextureIndex) end

---@param x number
---@param y number
---@param z number
---@return number
function GetHashOfMapAreaAtCoords(x, y, z) end

---@return number
function GetHashOfThisScriptName() end

---@param dx number
---@param dy number
---@return number
function GetHeadingFromVector_2d(dx, dy) end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@return number
function GetHeightmapBottomZForArea(x1, y1, x2, y2) end

---@param x number
---@param y number
---@return number
function GetHeightmapBottomZForPosition(x, y) end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@return number
function GetHeightmapTopZForArea(x1, y1, x2, y2) end

---@param x number
---@param y number
---@return number
function GetHeightmapTopZForPosition(x, y) end

---@param heli number
---@return number
function GetHeliBodyHealth(heli) end

---@param heli number
---@return boolean
function GetHeliDisableExplodeFromBodyDamage(heli) end

---@param heli Vehicle
---@return number
function GetHeliEngineHealth(heli) end

---@param heli number
---@return number
function GetHeliGasTankHealth(heli) end

---@param heli number
---@return number
function GetHeliMainRotorDamageScale(heli) end

---@param vehicle Vehicle
---@return number
function GetHeliMainRotorHealth(vehicle) end

---@param heli number
---@return number
function GetHeliPitchControl(heli) end

---@param heli number
---@return number
function GetHeliRearRotorDamageScale(heli) end

---@param vehicle Vehicle
---@return number
function GetHeliRearRotorHealth(vehicle) end

---@param heli number
---@return number
function GetHeliRollControl(heli) end

---@param vehicle Vehicle
---@return number
function GetHeliTailBoomHealth(vehicle) end

---@param heli number
---@return number
function GetHeliTailRotorDamageScale(heli) end

---@param vehicle Vehicle
---@return number
function GetHeliTailRotorHealth(vehicle) end

---@param heli number
---@return number
function GetHeliThrottleControl(heli) end

---@param heli number
---@return number
function GetHeliYawControl(heli) end

---@return string
function GetHostId() end

---@param hudColorIndex number
---@return number
---@return number
---@return number
---@return number
function GetHudColour(hudColorIndex) end

---@param id number
---@return number
---@return number
function GetHudComponentAlign(id) end

---@param id number
---@return string
function GetHudComponentName(id) end

---@param id number
---@return vector3
function GetHudComponentPosition(id) end

---@param id number
---@return vector3
function GetHudComponentSize(id) end

---@param worldX number
---@param worldY number
---@param worldZ number
---@return boolean
---@return number
---@return number
function GetHudScreenPositionFromWorldPosition(worldX, worldY, worldZ) end
