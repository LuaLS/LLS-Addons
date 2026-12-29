---@meta

---@param ped Ped
---@param index number
---@return string
function GetPedCollectionName(ped, index) end

---@param ped Ped
---@param componentId number
---@param drawableId number
---@return string
function GetPedCollectionNameFromDrawable(ped, componentId, drawableId) end

---@param ped Ped
---@param anchorPoint number
---@param propIndex number
---@return string
function GetPedCollectionNameFromProp(ped, anchorPoint, propIndex) end

---@param ped Ped
---@return number
function GetPedCollectionsCount(ped) end

---@param ped Ped
---@return number
function GetPedCombatMovement(ped) end

---@param ped Ped
---@return number
function GetPedCombatRange(ped) end

---@param ped Ped
---@param flagId number
---@param p2 boolean
---@return boolean
function GetPedConfigFlag(ped, flagId, p2) end

---@param ped Ped
---@return boolean
---@return number
---@return number
function GetPedCurrentMovementSpeed(ped) end

---@param collection string|Hash
---@param overlay string|Hash
---@return number
function GetPedDecorationZoneFromHashes(collection, overlay) end

---@param ped Ped
---@return any
function GetPedDecorations(ped) end

---@param ped Ped
---@return number
function GetPedDecorationsState(ped) end

---@param ped Ped
---@param p1 boolean
---@return vector3
function GetPedDefensiveAreaPosition(ped, p1) end

---@return number
function GetPedDensityMultiplier() end

---@param ped Ped
---@return number
function GetPedDesiredHeading(ped) end

---@param ped Ped
---@return number
function GetPedDesiredMoveBlendRatio(ped) end

---@param ped Ped
---@return boolean
function GetPedDiesInWater(ped) end

---@param ped Ped
---@param componentId number
---@param collection string
---@param drawableId number
---@return number
function GetPedDrawableGlobalIndexFromCollection(ped, componentId, collection, drawableId) end

---@param ped Ped
---@param componentId number
---@return number
function GetPedDrawableVariation(ped, componentId) end

---@param ped Ped
---@param componentId number
---@return number
function GetPedDrawableVariationCollectionLocalIndex(ped, componentId) end

---@param ped Ped
---@param componentId number
---@return string
function GetPedDrawableVariationCollectionName(ped, componentId) end

---@param ped Ped
---@return number
function GetPedEmissiveIntensity(ped) end

---@param ped Ped
---@return number
function GetPedEnveffScale(ped) end

---@param ped Ped
---@param eventType number
---@param outData? number
---@return boolean
---@return number
function GetPedEventData(ped, eventType, outData) end

---@param ped Ped
---@param worldSpace boolean
---@return vector3
function GetPedExtractedDisplacement(ped, worldSpace) end

---@param ped Ped
---@return number
function GetPedEyeColor(ped) end

---@param ped Ped
---@param index number
---@return number
function GetPedFaceFeature(ped, index) end

---@param ped Ped
---@param p1 boolean
function GetPedFloodInvincibility(ped, p1) end

---@param ped Ped
---@return number
function GetPedGroupIndex(ped) end

---@param ped Ped
---@return number
function GetPedHairColor(ped) end

---@param ped Ped
---@return number
function GetPedHairHighlightColor(ped) end

---@param hairColorIndex number
---@return number
---@return number
---@return number
function GetPedHairRgbColor(hairColorIndex) end

---@param ped Ped
---@param headBlendData? number
---@return boolean
---@return number
function GetPedHeadBlendData(ped, headBlendData) end

---@param _type number
---@return number
function GetPedHeadBlendFirstIndex(_type) end

---@param _type number
---@return number
function GetPedHeadBlendNumHeads(_type) end

---@param ped Ped
---@param index number
---@return boolean
---@return number
---@return number
---@return number
---@return number
---@return number
function GetPedHeadOverlayData(ped, index) end

---@param overlayID number
---@return number
function GetPedHeadOverlayNum(overlayID) end

---@param ped Ped
---@param overlayID number
---@return number
function GetPedHeadOverlayValue(ped, overlayID) end

---@param ped Ped
---@return number
function GetPedHelmetStoredHatPropIndex(ped) end

---@param ped Ped
---@return number
function GetPedHelmetStoredHatTexIndex(ped) end

---@param ped Ped
---@return number
function GetPedIlluminatedClothingGlowIntensity(ped) end

---@param vehicle Vehicle
---@param seatIndex number
---@return Ped
function GetPedInVehicleSeat(vehicle, seatIndex) end

---@param entity Entity
---@return number
function GetPedIndexFromEntityIndex(entity) end

---@param explosionType number
---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param radius number
---@return number
function GetPedInsideExplosionArea(explosionType, x1, y1, z1, x2, y2, z2, radius) end

---@param ped Ped
---@return number
function GetPedKiller(ped) end

---@param ped Ped
---@param outBone? number
---@return boolean
---@return number
function GetPedLastDamageBone(ped, outBone) end

---@param ped Ped
---@return boolean
---@return vector3
function GetPedLastWeaponImpactCoord(ped) end

---@param makeupColorIndex number
---@return number
---@return number
---@return number
function GetPedMakeupRgbColor(makeupColorIndex) end

---@param ped Ped
---@return number
function GetPedMaxHealth(ped) end

---@param modelHash string|Hash
---@return number
function GetPedModelHealthConfig(modelHash) end

---@param modelHash string|Hash
---@return number
function GetPedModelPersonality(modelHash) end

---@param ped Ped
---@return number
function GetPedMoney(ped) end

---@param ped Ped
---@return number
function GetPedMovementClipset(ped) end

---@param ped Ped
---@param ignore number
---@return number
---@return number
function GetPedNearbyPeds(ped, ignore) end

---@param ped Ped
---@param sizeAndVehs? number
---@return number
---@return number
function GetPedNearbyVehicles(ped, sizeAndVehs) end

---@param ped Ped
---@param componentId number
---@return number
function GetPedPaletteVariation(ped, componentId) end

---@param ped Ped
---@return number
function GetPedParachuteLandingType(ped) end

---@param ped Ped
---@return number
function GetPedParachuteState(ped) end

---@param ped Ped
---@param outTintIndex? number
---@return number
function GetPedParachuteTintIndex(ped, outTintIndex) end

---@param ped Ped
---@param anchorPoint number
---@return number
function GetPedPropCollectionLocalIndex(ped, anchorPoint) end

---@param ped Ped
---@param anchorPoint number
---@return string
function GetPedPropCollectionName(ped, anchorPoint) end

---@param ped Ped
---@param anchorPoint number
---@param collection string
---@param propIndex number
---@return number
function GetPedPropGlobalIndexFromCollection(ped, anchorPoint, collection, propIndex) end

---@param ped Ped
---@param componentId number
---@return number
function GetPedPropIndex(ped, componentId) end

---@param ped Ped
---@param componentId number
---@return number
function GetPedPropTextureIndex(ped, componentId) end

---@param ped Ped
---@param bone number
---@return number
function GetPedRagdollBoneIndex(ped, bone) end

---@param ped Ped
---@return number
function GetPedRelationshipGroupDefaultHash(ped) end

---@param ped Ped
---@return number
function GetPedRelationshipGroupHash(ped) end

---@param ped Ped
---@param flagId number
---@return boolean
function GetPedResetFlag(ped, flagId) end

---@param ped Ped
---@return number
function GetPedScriptTaskCommand(ped) end

---@param ped Ped
---@return number
function GetPedScriptTaskStage(ped) end

---@param ped Ped
---@return number
function GetPedSourceOfDamage(ped) end

---@param ped Ped
---@return number
function GetPedSourceOfDeath(ped) end

---@param ped Ped
---@param index number
---@return number
function GetPedSpecificTaskType(ped, index) end

---@param ped Ped
---@return boolean
function GetPedStealthMovement(ped) end

---@param ped Ped
---@return number
function GetPedSweat(ped) end

---@param ped Ped
---@param p1 number
---@return number
function GetPedTaskCombatTarget(ped, p1) end

---@param ped Ped
---@param componentId number
---@return number
function GetPedTextureVariation(ped, componentId) end

---@param ped Ped
---@return number
function GetPedTimeOfDeath(ped) end

---@param ped Ped
---@return number
function GetPedType(ped) end

---@param vehicle Vehicle
---@param doorIndex number
---@return number
function GetPedUsingVehicleDoor(vehicle, doorIndex) end

---@param ped Ped
---@return number
function GetPedVisualFieldCenterAngle(ped) end

---@param p0 number
---@return number
function GetPedWaypointDistance(p0) end

---@param ped Ped
---@return number
function GetPedWaypointProgress(ped) end

---@param ped Ped
---@param weaponHash string|Hash
---@param camoComponentHash string|Hash
---@return number
function GetPedWeaponLiveryColor(ped, weaponHash, camoComponentHash) end

---@param ped Ped
---@param weaponHash string|Hash
---@return number
function GetPedWeaponTintIndex(ped, weaponHash) end

---@param ped Ped
---@param weaponSlot string|Hash
---@return number
function GetPedWeapontypeInSlot(ped, weaponSlot) end

---@param id number
---@return string
function GetPedheadshotTxdString(id) end

---@param ped Ped
---@return number
function GetPedsJacker(ped) end

---@param ped Ped
---@return number
function GetPhoneGestureAnimCurrentTime(ped) end

---@param ped Ped
---@return number
function GetPhoneGestureAnimTotalTime(ped) end

---@param pickup Pickup
---@return vector3
function GetPickupCoords(pickup) end

---@return number
function GetPickupGenerationRangeMultiplier() end

---@param pickupHash string|Hash
---@return number
function GetPickupHash(pickupHash) end

---@param weapon string|Hash
---@return number
function GetPickupHashFromWeapon(weapon) end

---@param pickup Pickup
---@return number
function GetPickupObject(pickup) end

---@param aircraft number
---@return number
function GetPlaneHoverModePercentage(aircraft) end

---@param aircraft number
---@return number
function GetPlaneVtolDirection(aircraft) end

---@param p0 number
---@return string
function GetPlayerAdvancedModifierPrivileges(p0) end

---@param playerSrc string
---@return vector3
function GetPlayerCameraRotation(playerSrc) end

---@param player Player
---@return number
function GetPlayerCurrentStealthNoise(player) end

---@param playerSrc string
---@return string
function GetPlayerEndpoint(playerSrc) end

---@overload fun(playerSrc: string): number
---@param player Player
---@return number
function GetPlayerFakeWantedLevel(player) end

---@param playerSrc string
---@return vector3
function GetPlayerFocusPos(playerSrc) end

---@param index number
---@return string?
function GetPlayerFromIndex(index) end

---@param serverId number
---@return Player
function GetPlayerFromServerId(serverId) end

---@param bagName string
---@return number
function GetPlayerFromStateBagName(bagName) end

---@param player Player
---@return number
function GetPlayerGroup(player) end

---@param playerSrc string
---@return string
function GetPlayerGuid(playerSrc) end

---@param player Player
---@return boolean
function GetPlayerHasReserveParachute(player) end

---@param variableName string
---@param value number
function GetPlayerHeadsetSoundAlternate(variableName, value) end

---@param player Player
---@return number
function GetPlayerHealthRechargeLimit(player) end

---@param playerSrc string
---@param identiferIndex number
---@return string?
function GetPlayerIdentifier(playerSrc, identiferIndex) end

---@param playerSrc string
---@param identifierType string
---@return string?
function GetPlayerIdentifierByType(playerSrc, identifierType) end

---@return number
function GetPlayerIndex() end

---@overload fun(playerSrc: string): boolean
---@param player Player
---@return boolean
function GetPlayerInvincible(player) end

---@param player Player
---@return boolean
function GetPlayerInvincible_2(player) end

---@return number
function GetPlayerKillFallHeight() end

---@param playerSrc string
---@return number
function GetPlayerLastMsg(playerSrc) end

---@overload fun(playerSrc: string): number
---@param player Player
---@return number
function GetPlayerMaxArmour(player) end

---@param playerSrc string
---@return number
function GetPlayerMaxHealth(playerSrc) end

---@param playerId Player
---@return number
function GetPlayerMaxStamina(playerId) end

---@overload fun(playerId: string): number
---@param playerId Player
---@return number
function GetPlayerMeleeWeaponDamageModifier(playerId) end

---@param playerId Player
---@return number
function GetPlayerMeleeWeaponDefenseModifier(playerId) end

---@param player Player
---@return number
function GetPlayerParachuteModelOverride(player) end

---@param player Player
---@param tintIndex? number
---@return number
function GetPlayerParachutePackTintIndex(player, tintIndex) end

---@param player Player
---@return number
---@return number
---@return number
function GetPlayerParachuteSmokeTrailColor(player) end

---@param player Player
---@param tintIndex? number
---@return number
function GetPlayerParachuteTintIndex(player, tintIndex) end

---@overload fun(playerSrc: string): Ped
---@param playerId Player
---@return Ped
function GetPlayerPed(playerId) end

---@param ped Ped
---@return number
function GetPlayerPedIsFollowing(ped) end
