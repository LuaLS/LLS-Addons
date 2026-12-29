---@meta

---@param vehicle Vehicle
---@param wheelId number
---@return number
function GetHydraulicWheelValue(vehicle, wheelId) end

---@return number
function GetIdOfNextThreadInEnumeration() end

---@return number
function GetIdOfThisThread() end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@return number
function GetIdealPlayerSwitchType(x1, y1, z1, x2, y2, z2) end

---@return number
function GetIndexOfCurrentLevel() end

---@param p0 number
---@param p1 number
---@return number
function GetIndexedItemInItemset(p0, p1) end

---@return number
function GetInstanceId() end

---@param x number
---@param y number
---@param z number
---@return number
function GetInteriorAtCoords(x, y, z) end

---@param x number
---@param y number
---@param z number
---@param interiorType string
---@return number
function GetInteriorAtCoordsWithType(x, y, z, interiorType) end

---@param x number
---@param y number
---@param z number
---@param typeHash string|Hash
---@return number
function GetInteriorAtCoordsWithTypehash(x, y, z, typeHash) end

---@param interiorId number
---@return number
---@return number
---@return number
---@return number
---@return number
---@return number
function GetInteriorEntitiesExtents(interiorId) end

---@param x number
---@param y number
---@param z number
---@return number
function GetInteriorFromCollision(x, y, z) end

---@param entity Entity
---@return number
function GetInteriorFromEntity(entity) end

---@return number
function GetInteriorFromGameplayCam() end

---@return number
function GetInteriorFromPrimaryView() end

---@param interior number
---@return number
function GetInteriorGroupId(interior) end

---@param interior number
---@return number
function GetInteriorHeading(interior) end

---@param interior number
---@return vector3
---@return number
function GetInteriorInfo(interior) end

---@param interior number
---@return vector3
---@return number
function GetInteriorLocationAndNamehash(interior) end

---@param interiorId number
---@param portalIndex number
---@param cornerIndex number
---@return number
---@return number
---@return number
function GetInteriorPortalCornerPosition(interiorId, portalIndex, cornerIndex) end

---@param interiorId number
---@return number
function GetInteriorPortalCount(interiorId) end

---@param interiorId number
---@param portalIndex number
---@param entityIndex number
---@return number
function GetInteriorPortalEntityArchetype(interiorId, portalIndex, entityIndex) end

---@param interiorId number
---@param portalIndex number
---@return number
function GetInteriorPortalEntityCount(interiorId, portalIndex) end

---@param interiorId number
---@param portalIndex number
---@param entityIndex number
---@return number
function GetInteriorPortalEntityFlag(interiorId, portalIndex, entityIndex) end

---@param interiorId number
---@param portalIndex number
---@param entityIndex number
---@return number
---@return number
---@return number
function GetInteriorPortalEntityPosition(interiorId, portalIndex, entityIndex) end

---@param interiorId number
---@param portalIndex number
---@param entityIndex number
---@return number
---@return number
---@return number
---@return number
function GetInteriorPortalEntityRotation(interiorId, portalIndex, entityIndex) end

---@param interiorId number
---@param portalIndex number
---@return number
function GetInteriorPortalFlag(interiorId, portalIndex) end

---@param interiorId number
---@param portalIndex number
---@return number
function GetInteriorPortalRoomFrom(interiorId, portalIndex) end

---@param interiorId number
---@param portalIndex number
---@return number
function GetInteriorPortalRoomTo(interiorId, portalIndex) end

---@param interiorId number
---@return number
---@return number
---@return number
function GetInteriorPosition(interiorId) end

---@param interiorId number
---@return number
function GetInteriorRoomCount(interiorId) end

---@param interiorId number
---@param roomIndex number
---@return number
---@return number
---@return number
---@return number
---@return number
---@return number
function GetInteriorRoomExtents(interiorId, roomIndex) end

---@param interiorId number
---@param roomIndex number
---@return number
function GetInteriorRoomFlag(interiorId, roomIndex) end

---@param interiorId number
---@param roomHash number
---@return number
function GetInteriorRoomIndexByHash(interiorId, roomHash) end

---@param interiorId number
---@param roomIndex number
---@return string
function GetInteriorRoomName(interiorId, roomIndex) end

---@param interiorId number
---@param roomIndex number
---@return number
function GetInteriorRoomTimecycle(interiorId, roomIndex) end

---@param interiorId number
---@return number
---@return number
---@return number
---@return number
function GetInteriorRotation(interiorId) end

---@return string?
function GetInvokingResource() end

---@param entity Entity
---@param p1 number
---@return boolean
function GetIsArenaPropPhysicsDisabled(entity, p1) end

---@return boolean
function GetIsAutoSaveOff() end

---@param vehicle Vehicle
---@return boolean
function GetIsBoatCapsized(vehicle) end

---@param vehicle Vehicle
---@param doorIndex number
---@return boolean
function GetIsDoorValid(vehicle, doorIndex) end

---@param heli number
---@return boolean
function GetIsHeliEngineRunning(heli) end

---@return boolean
function GetIsHidef() end

---@param vehicle Vehicle
---@return boolean
function GetIsLeftVehicleHeadlightDamaged(vehicle) end

---@return boolean
function GetIsLoadingScreenActive() end

---@param toggle boolean
function GetIsMultiplayerBrief(toggle) end

---@param ped Ped
---@param gadgetHash string|Hash
---@return boolean
function GetIsPedGadgetEquipped(ped, gadgetHash) end

---@param xCoord number
---@param yCoord number
---@param zCoord number
---@param radius number
---@return boolean
function GetIsPetrolDecalInRange(xCoord, yCoord, zCoord, radius) end

---@param playerId Player
---@return boolean
function GetIsPlayerDrivingOnHighway(playerId) end

---@return boolean
function GetIsPlayerInAnimalForm() end

---@return boolean
function GetIsPreloadedConversationReady() end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param projectileHash string|Hash
---@param ownedByPlayer boolean
---@return boolean
---@return vector3
function GetIsProjectileTypeInArea(x1, y1, z1, x2, y2, z2, projectileHash, ownedByPlayer) end

---@param vehicle Vehicle
---@return boolean
function GetIsRightVehicleHeadlightDamaged(vehicle) end

---@param nodeID number
---@return boolean
function GetIsSlowRoadFlag(nodeID) end

---@param vehicle Vehicle
---@return boolean
function GetIsSubmarineVehicleTransformed(vehicle) end

---@param ped Ped
---@param taskIndex number
---@return boolean
function GetIsTaskActive(ped, taskIndex) end

---@return boolean
function GetIsUsingAlternateDriveby() end

---@param vehicleModel string|Hash
---@return boolean
function GetIsVehicleElectric(vehicleModel) end

---@param vehicle Vehicle
---@return boolean
function GetIsVehicleEmpDisabled(vehicle) end

---@param vehicle Vehicle
---@return boolean
function GetIsVehicleEngineRunning(vehicle) end

---@param vehicle Vehicle
---@return boolean
function GetIsVehiclePrimaryColourCustom(vehicle) end

---@param vehicle Vehicle
---@return boolean
function GetIsVehicleSecondaryColourCustom(vehicle) end

---@param vehicle Vehicle
---@return boolean
function GetIsVehicleShuntBoostActive(vehicle) end

---@param name string
---@return boolean
function GetIsWaypointRecordingLoaded(name) end

---@param vehicle Vehicle
---@return boolean
function GetIsWheelsLoweredStateActive(vehicle) end

---@return boolean
function GetIsWidescreen() end

---@param x number
---@return number
function GetItemsetSize(x) end

---@param ped Ped
---@return number
function GetJackTarget(ped) end

---@param entity Entity
---@return number
function GetKeyForEntityInRoom(entity) end

---@return number
function GetKillFallHeight() end

---@param labelName string
---@return string
function GetLabelText(labelName) end

---@param vehicle Vehicle
---@return number
function GetLandingGearState(vehicle) end

---@return number
function GetLastDrivenVehicle() end

---@param padIndex number
---@return boolean
function GetLastInputMethod(padIndex) end

---@param entity Entity
---@return number
function GetLastMaterialHitByEntity(entity) end

---@param vehicle Vehicle
---@param seatIndex number
---@return number
function GetLastPedInVehicleSeat(vehicle, seatIndex) end

---@param vehicle Vehicle
---@return number
function GetLastRammedVehicle(vehicle) end

---@param _string string
---@return number
function GetLengthOfLiteralString(_string) end

---@param _string string
---@return number
function GetLengthOfLiteralStringInBytes(_string) end

---@param _string string
---@return number
function GetLengthOfString(_string) end

---@param gxt string
---@return number
function GetLengthOfStringWithThisTextLabel(gxt) end

---@return number
function GetLevelBlipSprite() end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param planeX number
---@param planeY number
---@param planeZ number
---@param planeNormalX number
---@param planeNormalY number
---@param planeNormalZ number
---@param intersectionParameter? number
---@return boolean
---@return number
function GetLinePlaneIntersection(x1, y1, z1, x2, y2, z2, planeX, planeY, planeZ, planeNormalX, planeNormalY, planeNormalZ, intersectionParameter) end

---@param vehicle Vehicle
---@param liveryIndex number
---@return string
function GetLiveryName(vehicle, liveryIndex) end

---@return number
function GetLocalPlayerAimState() end

---@return number
function GetLocalPlayerAimState_2() end

---@return number
function GetLocalPlayerGamepadAimState() end

---@return number
---@return number
---@return number
---@return number
---@return number
---@return number
function GetLocalTime() end

---@param ped Ped
---@return number
function GetLockonDistanceOfCurrentPedWeapon(ped) end

---@param ped Ped
---@return number
function GetLockonRangeOfCurrentPedWeapon(ped) end

---@return number
function GetLodscale() end

---@return number
function GetMainPlayerBlipId() end

---@param modelHash string|Hash
---@return string
function GetMakeNameFromVehicleModel(modelHash) end

---@param makeupColorIndex number
---@return number
---@return number
---@return number
function GetMakeupRgbColor(makeupColorIndex) end

---@param index number
---@return boolean
---@return number
---@return number
---@return number
---@return number
---@return number
function GetMapZoomDataLevel(index) end

---@param mapDataHash number
---@param entityInternalIdx number
---@param entityHandle? number
---@return boolean
---@return number
function GetMapdataEntityHandle(mapDataHash, entityInternalIdx, entityHandle) end

---@param mapDataHash number
---@param entityInternalIdx number
---@param matrixPtr number
---@return boolean
function GetMapdataEntityMatrix(mapDataHash, entityInternalIdx, matrixPtr) end

---@param mapdataHandle string|Hash
---@return number
function GetMapdataFromHashKey(mapdataHandle) end

---@param ped Ped
---@param weaponHash string|Hash
---@param ammo? number
---@return boolean
---@return number
function GetMaxAmmo(ped, weaponHash, ammo) end

---@param ped Ped
---@param ammoType string|Hash
---@param ammo? number
---@return boolean
---@return number
function GetMaxAmmoByType(ped, ammoType, ammo) end

---@param ped Ped
---@param weaponHash string|Hash
---@param p2 boolean
---@return number
function GetMaxAmmoInClip(ped, weaponHash, p2) end

---@param ped Ped
---@param ammoType string|Hash
---@param ammo? number
---@return boolean
---@return number
function GetMaxAmmo_2(ped, ammoType, ammo) end

---@return number
function GetMaxNumNetworkObjects() end

---@return number
function GetMaxNumNetworkPeds() end

---@return number
function GetMaxNumNetworkPickups() end

---@return number
function GetMaxNumNetworkVehicles() end

---@param ped Ped
---@return number
function GetMaxRangeOfCurrentPedWeapon(ped) end

---@return number
function GetMaxWantedLevel() end

---@return number
function GetMaximumNumberOfCloudPhotos() end

---@return number
function GetMaximumNumberOfPhotos() end

---@return number
function GetMaximumNumberOfPhotos_2() end

---@param ped Ped
---@return number
function GetMeleeTargetForPed(ped) end

---@return number
---@return number
---@return number
function GetMenuLayoutChangedEventDetails() end

---@param p0 string|Hash
---@param p1? number
---@return boolean
---@return number
function GetMenuPedBoolStat(p0, p1) end

---@param p0 number
---@param p1? number
---@return boolean
---@return number
function GetMenuPedFloatStat(p0, p1) end

---@param p0 number
---@param p1? number
---@return boolean
---@return number
function GetMenuPedIntStat(p0, p1) end

---@param p0 number
---@param p2 number
---@param p3 number
---@return boolean
---@return number
function GetMenuPedMaskedIntStat(p0, p2, p3) end

---@return number
function GetMillisecondsPerGameMinute() end

---@param x number
---@param y number
---@param z number
---@return boolean
function GetMinimapFowCoordinateIsRevealed(x, y, z) end

---@return number
function GetMinimapFowDiscoveryRatio() end

---@return number
function GetMinimapRevealPercentage() end

---@return boolean
function GetMissionFlag() end

---@return vector3
function GetMobilePhonePosition() end

---@param renderId number
function GetMobilePhoneRenderId(renderId) end

---@param p1 number
---@return vector3
function GetMobilePhoneRotation(p1) end

---@param vehicle Vehicle
---@param modType number
---@return string
function GetModSlotName(vehicle, modType) end

---@param vehicle Vehicle
---@param modType number
---@param modValue number
---@return string
function GetModTextLabel(vehicle, modType, modValue) end
