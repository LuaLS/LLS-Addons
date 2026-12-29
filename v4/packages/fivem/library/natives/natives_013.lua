---@meta

---@param modelHash string|Hash
---@return vector3
---@return vector3
function GetModelDimensions(modelHash) end

---@param ped Ped
---@return number
function GetMount(ped) end

---@param scaleformHandle number
---@return boolean
---@return boolean
---@return number
---@return number
---@return number
function GetMouseEvent(scaleformHandle) end

---@return number
function GetMusicPlaytime() end

---@return number
function GetMusicVolSlider() end

---@param threadId number
---@return string
function GetNameOfThread(threadId) end

---@param x number
---@param y number
---@param z number
---@return string
function GetNameOfZone(x, y, z) end

---@param name string
---@return number
function GetNamedRendertargetRenderId(name) end

---@param ped Ped
---@return number
---@return number
---@return boolean
function GetNavmeshRouteDistanceRemaining(ped) end

---@param ped Ped
---@return number
function GetNavmeshRouteResult(ped) end

---@param entity Entity
---@return number
function GetNearestPlayerToEntity(entity) end

---@param entity Entity
---@param team number
---@return number
function GetNearestPlayerToEntityOnTeam(entity, team) end

---@param entity Entity
---@return number
function GetNetTypeFromEntity(entity) end

---@param soundId number
---@return number
function GetNetworkIdFromSoundId(soundId) end

---@return number
function GetNetworkTime() end

---@return number
function GetNetworkTimeAccurate() end

---@return number
function GetNewSelectedMissionCreatorBlip() end

---@return boolean
---@return number
---@return number
---@return number
function GetNextAudibleBeat() end

---@param blipSprite number
---@return number
function GetNextBlipInfoId(blipSprite) end

---@param index number
---@return number
function GetNextGpsDisabledZoneIndex(index) end

---@return number
function GetNextWeatherType() end

---@return number
function GetNextWeatherTypeHashName() end

---@param index number
---@param spStat boolean
---@param charStat boolean
---@param character number
---@param section string
---@return number
function GetNgstatBoolHash(index, spStat, charStat, character, section) end

---@param index number
---@param spStat boolean
---@param charStat boolean
---@param character number
---@param section string
---@return number
function GetNgstatIntHash(index, spStat, charStat, character, section) end

---@return boolean
function GetNoLoadingScreen() end

---@return number
function GetNorthRadarBlip() end

---@param x number
---@param y number
---@param z number
---@param nthClosest number
---@param nodeFlags number
---@param zMeasureMult number
---@param zTolerance number
---@return boolean
---@return vector3
function GetNthClosestVehicleNode(x, y, z, nthClosest, nodeFlags, zMeasureMult, zTolerance) end

---@param x number
---@param y number
---@param z number
---@param desiredX number
---@param desiredY number
---@param desiredZ number
---@param nthClosest number
---@param nodeFlags number
---@param zMeasureMult number
---@param zTolerance number
---@return boolean
---@return vector3
---@return number
function GetNthClosestVehicleNodeFavourDirection(x, y, z, desiredX, desiredY, desiredZ, nthClosest, nodeFlags, zMeasureMult, zTolerance) end

---@param x number
---@param y number
---@param z number
---@param nthClosest number
---@param nodeFlags number
---@param zMeasureMult number
---@param zTolerance number
---@return number
function GetNthClosestVehicleNodeId(x, y, z, nthClosest, nodeFlags, zMeasureMult, zTolerance) end

---@param x number
---@param y number
---@param z number
---@param nthClosest number
---@param nodeFlags number
---@param zMeasureMult number
---@param zTolerance number
---@return number
---@return vector3
---@return number
function GetNthClosestVehicleNodeIdWithHeading(x, y, z, nthClosest, nodeFlags, zMeasureMult, zTolerance) end

---@param x number
---@param y number
---@param z number
---@param nthClosest number
---@param nodeFlags number
---@param zMeasureMult number
---@param zTolerance number
---@return boolean
---@return vector3
---@return number
---@return number
function GetNthClosestVehicleNodeWithHeading(x, y, z, nthClosest, nodeFlags, zMeasureMult, zTolerance) end

---@return number
---@return number
function GetNuiCursorPosition() end

---@return number
function GetNumCommerceItems() end

---@param p0 boolean
---@return number
function GetNumCreatedMissionObjects(p0) end

---@param p0 boolean
---@return number
function GetNumCreatedMissionPeds(p0) end

---@param p0 boolean
---@return number
function GetNumCreatedMissionVehicles(p0) end

---@param character number
---@return number
function GetNumDecorations(character) end

---@param dispatchService number
---@return number
function GetNumDispatchedUnitsForPlayer(dispatchService) end

---@return number
function GetNumDlcVehicles() end

---@param dlcWeaponIndex number
---@return number
function GetNumDlcWeaponComponents(dlcWeaponIndex) end

---@param dlcWeaponIndex number
---@return number
function GetNumDlcWeaponComponentsSp(dlcWeaponIndex) end

---@return number
function GetNumDlcWeapons() end

---@return number
function GetNumDlcWeaponsSp() end

---@param componentHash string|Hash
---@return number
function GetNumForcedComponents(componentHash) end

---@return number
function GetNumHairColors() end

---@param overlayID number
---@return number
function GetNumHeadOverlayValues(overlayID) end

---@return number
function GetNumMakeupColors() end

---@return number
function GetNumMembershipDesc() end

---@param paintType number
---@param p1 boolean
---@return number
function GetNumModColors(paintType, p1) end

---@param vehicle Vehicle
---@return number
function GetNumModKits(vehicle) end

---@param posMinX number
---@param posMinY number
---@param posMinZ number
---@param posMaxX number
---@param posMaxY number
---@param posMaxZ number
---@return number
function GetNumNavmeshesExistingInArea(posMinX, posMinY, posMinZ, posMaxX, posMaxY, posMaxZ) end

---@param _type number
---@return number
function GetNumParentPedsOfType(_type) end

---@param playerSrc string
---@return number
function GetNumPlayerIdentifiers(playerSrc) end

---@return number
function GetNumPlayerIndices() end

---@param playerSrc string
---@return number
function GetNumPlayerTokens(playerSrc) end

---@param character number
---@param p1 number
---@param p2 number
---@param p3 boolean
---@param p4 number
---@param componentId number
---@return number
function GetNumPropsFromOutfit(character, p1, p2, p3, p4, componentId) end

---@param p0 boolean
---@return number
function GetNumReservedMissionObjects(p0) end

---@param p0 boolean
---@return number
function GetNumReservedMissionPeds(p0) end

---@param p0 boolean
---@return number
function GetNumReservedMissionVehicles(p0) end

---@param resourceName string
---@param metadataKey string
---@return number
function GetNumResourceMetadata(resourceName, metadataKey) end

---@return number
function GetNumResources() end

---@return number
function GetNumSuccessfulStuntJumps() end

---@param character number
---@return number
function GetNumTattooShopDlcItems(character) end

---@return number
function GetNumUnlockedRadioStations() end

---@param vehicle Vehicle
---@param modType number
---@return number
function GetNumVehicleMods(vehicle, modType) end

---@return number
function GetNumVehicleWindowTints() end

---@return number
function GetNumberOfActiveBlips() end

---@param dispatchService number
---@return number
function GetNumberOfDispatchedUnitsForPlayer(dispatchService) end

---@param eventGroup number
---@return number
function GetNumberOfEvents(eventGroup) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@return number
function GetNumberOfFiresInRange(x, y, z, radius) end

---@param stackSize number
---@return number
function GetNumberOfFreeStacksOfThisSize(stackSize) end

---@param scriptHash string|Hash
---@return number
function GetNumberOfInstancesOfScriptWithNameHash(scriptHash) end

---@param scriptHash string|Hash
---@return number
function GetNumberOfInstancesOfStreamedScript(scriptHash) end

---@param newsStory number
---@return boolean
function GetNumberOfPassengerVoiceVariations(newsStory) end

---@param ped Ped
---@param componentId number
---@param collection string
---@return number
function GetNumberOfPedCollectionDrawableVariations(ped, componentId, collection) end

---@param ped Ped
---@param anchorPoint number
---@param collection string
---@return number
function GetNumberOfPedCollectionPropDrawableVariations(ped, anchorPoint, collection) end

---@param ped Ped
---@param anchorPoint number
---@param collection string
---@param propIndex number
---@return number
function GetNumberOfPedCollectionPropTextureVariations(ped, anchorPoint, collection, propIndex) end

---@param ped Ped
---@param componentId number
---@param collection string
---@param drawableId number
---@return number
function GetNumberOfPedCollectionTextureVariations(ped, componentId, collection, drawableId) end

---@param ped Ped
---@param componentId number
---@return number
function GetNumberOfPedDrawableVariations(ped, componentId) end

---@param ped Ped
---@param propId number
---@return number
function GetNumberOfPedPropDrawableVariations(ped, propId) end

---@param ped Ped
---@param propId number
---@param drawableId number
---@return number
function GetNumberOfPedPropTextureVariations(ped, propId, drawableId) end

---@param ped Ped
---@param componentId number
---@param drawableId number
---@return number
function GetNumberOfPedTextureVariations(ped, componentId, drawableId) end

---@return number
function GetNumberOfPhotos() end

---@return number
function GetNumberOfPlayers() end

---@param team number
---@return number
function GetNumberOfPlayersInTeam(team) end

---@param scriptHash string|Hash
---@return number
function GetNumberOfReferencesOfScriptWithNameHash(scriptHash) end

---@return number
function GetNumberOfStreamingRequests() end

---@param vehicle Vehicle
---@return number
function GetNumberOfVehicleColours(vehicle) end

---@param vehicle Vehicle
---@return number
function GetNumberOfVehicleDoors(vehicle) end

---@return number
function GetNumberOfVehicleNumberPlates() end

---@param p0 number
---@param p1 boolean
---@return number
function GetObjectFragmentDamageHealth(p0, p1) end

---@param entity Entity
---@return number
function GetObjectIndexFromEntityIndex(entity) end

---@param xPos number
---@param yPos number
---@param zPos number
---@param heading number
---@param xOffset number
---@param yOffset number
---@param zOffset number
---@return vector3
function GetObjectOffsetFromCoords(xPos, yPos, zPos, heading, xOffset, yOffset, zOffset) end

---@param object Object
---@return number
function GetObjectTextureVariation(object) end

---@param xPos number
---@param yPos number
---@param zPos number
---@param heading number
---@param xOffset number
---@param yOffset number
---@param zOffset number
---@return vector3
function GetOffsetFromCoordAndHeadingInWorldCoords(xPos, yPos, zPos, heading, xOffset, yOffset, zOffset) end

---@param entity Entity
---@param posX number
---@param posY number
---@param posZ number
---@return vector3
function GetOffsetFromEntityGivenWorldCoords(entity, posX, posY, posZ) end

---@param entity Entity
---@param offsetX number
---@param offsetY number
---@param offsetZ number
---@return vector3
function GetOffsetFromEntityInWorldCoords(entity, offsetX, offsetY, offsetZ) end

---@param interior number
---@param x number
---@param y number
---@param z number
---@return vector3
function GetOffsetFromInteriorInWorldCoords(interior, x, y, z) end

---@return string
function GetOnlineVersion() end

---@return string
function GetOnscreenKeyboardResult() end

---@param index number
---@param spStat boolean
---@param charStat boolean
---@param character number
---@return number
function GetPackedBoolStatKey(index, spStat, charStat, character) end

---@param index number
---@param spStat boolean
---@param charStat boolean
---@param character number
---@return number
function GetPackedIntStatKey(index, spStat, charStat, character) end

---@param index number
---@param spStat boolean
---@param charStat boolean
---@param character number
---@return number
function GetPackedTitleUpdateBoolStatKey(index, spStat, charStat, character) end

---@param index number
---@param spStat boolean
---@param charStat boolean
---@param character number
---@return number
function GetPackedTitleUpdateIntStatKey(index, spStat, charStat, character) end

---@param index number
---@param spStat boolean
---@param charStat boolean
---@param character number
---@return number
function GetPackedTuBoolStatKey(index, spStat, charStat, character) end

---@param index number
---@param spStat boolean
---@param charStat boolean
---@param character number
---@return number
function GetPackedTuIntStatKey(index, spStat, charStat, character) end

---@return number
function GetParkedVehicleDensityMultiplier() end

---@param password string
---@return string
function GetPasswordHash(password) end

---@return vector3
function GetPauseMapPointerWorldPosition() end

---@return vector3
function GetPauseMenuCursorPosition() end

---@return vector3
function GetPauseMenuPosition() end

---@return number
---@return number
function GetPauseMenuSelection() end

---@return number
---@return number
---@return number
function GetPauseMenuSelectionData() end

---@return number
function GetPauseMenuState() end

---@param ped Ped
---@return number
function GetPedAccuracy(ped) end

---@param ped Ped
---@return number
function GetPedAlertness(ped) end

---@param ped Ped
---@param ammoType string|Hash
---@return number
function GetPedAmmoByType(ped, ammoType) end

---@param ped Ped
---@param weaponHash string|Hash
---@return number
function GetPedAmmoType(ped, weaponHash) end

---@param ped Ped
---@param weaponHash string|Hash
---@return number
function GetPedAmmoTypeFromWeapon(ped, weaponHash) end

---@param ped Ped
---@param weaponHash string|Hash
---@return number
function GetPedAmmoTypeFromWeapon_2(ped, weaponHash) end

---@param ped Ped
---@return number
function GetPedArmour(ped) end

---@param groupID number
---@return number
function GetPedAsGroupLeader(groupID) end

---@param groupID number
---@param memberNumber number
---@return number
function GetPedAsGroupMember(groupID, memberNumber) end

---@param ped Ped
---@param boneId number
---@param offsetX number
---@param offsetY number
---@param offsetZ number
---@return vector3
function GetPedBoneCoords(ped, boneId, offsetX, offsetY, offsetZ) end

---@param ped Ped
---@param boneId number
---@return number
function GetPedBoneIndex(ped, boneId) end

---@param ped Ped
---@return number
function GetPedCauseOfDeath(ped) end

---@param ped Ped
---@param componentId number
---@param drawableId number
---@return number
function GetPedCollectionLocalIndexFromDrawable(ped, componentId, drawableId) end

---@param ped Ped
---@param anchorPoint number
---@param propIndex number
---@return number
function GetPedCollectionLocalIndexFromProp(ped, anchorPoint, propIndex) end
