---@meta

---@param blipSprite number
---@return number
function GetClosestBlipOfType(blipSprite) end

---@param x number
---@param y number
---@param z number
---@return boolean
---@return vector3
function GetClosestFirePos(x, y, z) end

---@param x number
---@param y number
---@param z number
---@param zMeasureMult number
---@param zTolerance number
---@return boolean
---@return vector3
function GetClosestMajorVehicleNode(x, y, z, zMeasureMult, zTolerance) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param modelHash string|Hash
---@param isMission boolean
---@param p6 boolean
---@param p7 boolean
---@return number
function GetClosestObjectOfType(x, y, z, radius, modelHash, isMission, p6, p7) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param p4 boolean
---@param p5 boolean
---@param p7 boolean
---@param p8 boolean
---@param pedType number
---@return boolean
---@return number
function GetClosestPed(x, y, z, radius, p4, p5, p7, p8, pedType) end

---@param x number
---@param y number
---@param z number
---@param minimumEdgeLength number
---@param minimumLaneCount number
---@param onlyMajorRoads boolean
---@return boolean
---@return vector3
---@return vector3
---@return number
---@return number
---@return number
function GetClosestRoad(x, y, z, minimumEdgeLength, minimumLaneCount, onlyMajorRoads) end

---@param radius number
---@return any
function GetClosestTrackNodes(radius) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param modelHash string|Hash
---@param flags number
---@return number
function GetClosestVehicle(x, y, z, radius, modelHash, flags) end

---@param x number
---@param y number
---@param z number
---@param nodeFlags number
---@param zMeasureMult number
---@param zTolerance number
---@return boolean
---@return vector3
function GetClosestVehicleNode(x, y, z, nodeFlags, zMeasureMult, zTolerance) end

---@param x number
---@param y number
---@param z number
---@param nodeFlags number
---@param zMeasureMult number
---@param zTolerance number
---@return boolean
---@return vector3
---@return number
function GetClosestVehicleNodeWithHeading(x, y, z, nodeFlags, zMeasureMult, zTolerance) end

---@return number
function GetCloudHatOpacity() end

---@return number
function GetCloudTimeAsInt() end

---@return string
function GetCloudTimeAsString() end

---@param entity Entity
---@return vector3
function GetCollisionNormalOfLastHitForEntity(entity) end

---@param colShapeId number
---@return boolean
---@return number
---@return number
---@return number
function GetColshapeCircleData(colShapeId) end

---@param colShapeId number
---@return boolean
---@return number
---@return number
---@return number
---@return number
---@return number
---@return number
function GetColshapeCuboidData(colShapeId) end

---@param colShapeId number
---@return boolean
---@return number
---@return number
---@return number
---@return number
---@return number
function GetColshapeCylinderData(colShapeId) end

---@param colShapeId number
---@return boolean
---@return number
---@return number
function GetColshapePolygonData(colShapeId) end

---@param colShapeId number
---@return boolean
---@return number
---@return number
---@return number
---@return number
---@return number
---@return number
function GetColshapeRectangleData(colShapeId) end

---@param colShapeId number
---@return boolean
---@return number
---@return number
---@return number
---@return number
function GetColshapeSphereData(colShapeId) end

---@param ped Ped
---@param p1 number
---@return number
function GetCombatFloat(ped, p1) end

---@param index number
---@param index2 number
---@return string
function GetCommerceItemCat(index, index2) end

---@param index number
---@return string
function GetCommerceItemId(index) end

---@param index number
---@return string
function GetCommerceItemName(index) end

---@param index number
---@return number
function GetCommerceItemNumCats(index) end

---@param index number
---@return string
function GetCommerceItemTexturename(index) end

---@param index number
---@return string
function GetCommerceProductPrice(index) end

---@return string
function GetConsoleBuffer() end

---@param p0 number
---@return number
function GetContentCategory(p0) end

---@param p0 number
---@return number
function GetContentDescriptionHash(p0) end

---@param p0 number
---@param p1 number
---@return number
function GetContentFileVersion(p0, p1) end

---@param p0 number
---@return string
function GetContentId(p0) end

---@param p0 number
---@return string
function GetContentUserId(p0) end

---@param padIndex number
---@param controlGroup number
---@param p2 boolean
---@return string
function GetControlGroupInstructionalButton(padIndex, controlGroup, p2) end

---@param padIndex number
---@param control number
---@param p2 boolean
---@return string
function GetControlInstructionalButton(padIndex, control, p2) end

---@param padIndex number
---@param control number
---@return number
function GetControlNormal(padIndex, control) end

---@param padIndex number
---@param control number
---@return number
function GetControlUnboundNormal(padIndex, control) end

---@param padIndex number
---@param control number
---@return number
function GetControlValue(padIndex, control) end

---@param varName string
---@param default_ string
---@return string
function GetConvar(varName, default_) end

---@param varName string
---@param defaultValue boolean
---@return boolean
function GetConvarBool(varName, defaultValue) end

---@param varName string
---@param defaultValue number
---@return number
function GetConvarFloat(varName, defaultValue) end

---@param varName string
---@param default_ number
---@return number
function GetConvarInt(varName, default_) end

---@param vehicle Vehicle
---@return number
function GetConvertibleRoofState(vehicle) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param modelHash string|Hash
---@param rotationOrder number
---@return number
---@return vector3
---@return vector3
function GetCoordsAndRotationOfClosestObjectOfType(x, y, z, radius, modelHash, rotationOrder) end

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
function GetCoordsOfProjectileTypeInArea(x1, y1, z1, x2, y2, z2, projectileHash, ownedByPlayer) end

---@param ped Ped
---@param weaponHash string|Hash
---@param distance number
---@param ownedByPlayer boolean
---@return boolean
---@return vector3
function GetCoordsOfProjectileTypeWithinDistance(ped, weaponHash, distance, ownedByPlayer) end

---@return number
function GetCurrentFrontendMenu() end

---@return number
function GetCurrentFrontendMenuVersion() end

---@return string
function GetCurrentGameName() end

---@return number
function GetCurrentIntensity() end

---@return number
function GetCurrentLanguage() end

---@return number
function GetCurrentLanguageId() end

---@return number
function GetCurrentNotification() end

---@return number
function GetCurrentNumberOfCloudPhotos() end

---@return number
function GetCurrentNumberOfPhotos() end

---@param ped Ped
---@param weaponHash? number
---@return boolean
---@return number
function GetCurrentPedVehicleWeapon(ped, weaponHash) end

---@overload fun(ped: Ped): number
---@param ped Ped
---@param p2 boolean
---@return boolean
---@return number
function GetCurrentPedWeapon(ped, p2) end

---@param ped Ped
---@return number
function GetCurrentPedWeaponEntityIndex(ped) end

---@param vehicle Vehicle
---@return number
function GetCurrentPlaybackForVehicle(vehicle) end

---@param radioStationName string
---@return number
function GetCurrentRadioStationHash(radioStationName) end

---@param radioStationName string
---@return number
function GetCurrentRadioTrackName(radioStationName) end

---@param radioStationName string
---@return number
function GetCurrentRadioTrackPlaybackTime(radioStationName) end

---@return string
function GetCurrentResourceName() end

---@return number
function GetCurrentScriptedConversationLine() end

---@return string
function GetCurrentServerEndpoint() end

---@param radioStationName string
---@return number
function GetCurrentTrackSoundName(radioStationName) end

---@return number
function GetCurrentWebpageId() end

---@return number
function GetCurrentWebsiteId() end

---@param cutsceneName string
---@return number
function GetCutFileNumSections(cutsceneName) end

---@return number
function GetCutsceneEndTime() end

---@return number
function GetCutscenePlayTime() end

---@return number
function GetCutsceneSectionPlaying() end

---@return number
function GetCutsceneTime() end

---@return number
function GetCutsceneTotalDuration() end

---@param entity Entity
---@param _type number
---@return vector3
function GetDamping(entity, _type) end

---@param posixTime number
---@param timeStructure? number
---@return number
function GetDateAndTimeFromUnixEpoch(posixTime, timeStructure) end

---@param ped Ped
---@param p1 number
---@param p2 number
---@return vector3
function GetDeadPedPickupCoords(ped, p1, p2) end

---@return number
function GetDebugCamera() end

---@param decal number
---@return number
function GetDecalWashLevel(decal) end

---@return number
function GetDeepOceanScaler() end

---@return number
function GetDefaultScriptRendertargetRenderId() end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param name string
---@return number
function GetDesObject(x, y, z, radius, name) end

---@param object Object
---@return number
function GetDesObjectAnimProgress(object) end

---@param object Object
---@return number
function GetDesObjectState(object) end

---@param padIndex number
---@param control number
---@return number
function GetDisabledControlNormal(padIndex, control) end

---@param padIndex number
---@param control number
---@return number
function GetDisabledControlUnboundNormal(padIndex, control) end

---@param modelHash string|Hash
---@return string
function GetDisplayNameFromVehicleModel(modelHash) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param useZ boolean
---@return number
function GetDistanceBetweenCoords(x1, y1, z1, x2, y2, z2, useZ) end

---@param dlcVehicleIndex number
---@param outData? number
---@return boolean
---@return number
function GetDlcVehicleData(dlcVehicleIndex, outData) end

---@param dlcVehicleIndex number
---@return number
function GetDlcVehicleFlags(dlcVehicleIndex) end

---@param hash string|Hash
---@return number
function GetDlcVehicleModLockHash(hash) end

---@param dlcVehicleIndex number
---@return number
function GetDlcVehicleModel(dlcVehicleIndex) end

---@param dlcWeaponIndex number
---@param dlcWeapCompIndex number
---@param ComponentDataPtr? number
---@return boolean
---@return number
function GetDlcWeaponComponentData(dlcWeaponIndex, dlcWeapCompIndex, ComponentDataPtr) end

---@param dlcWeaponIndex number
---@param dlcWeapCompIndex number
---@param ComponentDataPtr? number
---@return boolean
---@return number
function GetDlcWeaponComponentDataSp(dlcWeaponIndex, dlcWeapCompIndex, ComponentDataPtr) end

---@param dlcWeaponIndex number
---@param outData? number
---@return boolean
---@return number
function GetDlcWeaponData(dlcWeaponIndex, outData) end

---@param dlcWeaponIndex number
---@param outData? number
---@return boolean
---@return number
function GetDlcWeaponDataSp(dlcWeaponIndex, outData) end

---@param vehicle Vehicle
---@return boolean
function GetDoesVehicleHaveTombstone(vehicle) end

---@param vehicle Vehicle
---@return boolean
function GetDriftTyresEnabled(vehicle) end

---@param duiObject number
---@return string
function GetDuiHandle(duiObject) end

---@param entity Entity
---@return number
function GetEntityAddress(entity) end

---@param entity Entity
---@return number
function GetEntityAlpha(entity) end

---@param entity Entity
---@param animDict string
---@param animName string
---@return number
function GetEntityAnimCurrentTime(entity, animDict, animName) end

---@param entity Entity
---@param animDict string
---@param animName string
---@return number
function GetEntityAnimTotalTime(entity, animDict, animName) end

---@param entity Entity
---@return string
function GetEntityArchetypeName(entity) end

---@param entity Entity
---@return Entity
function GetEntityAttachedTo(entity) end

---@param vehicle Vehicle
---@return number
function GetEntityAttachedToCargobob(vehicle) end

---@param towTruck number
---@return number
function GetEntityAttachedToTowTruck(towTruck) end

---@param entity Entity
---@return number
function GetEntityBoneCount(entity) end

---@param entity Entity
---@param boneName string
---@return number
function GetEntityBoneIndexByName(entity, boneName) end

---@param entity Entity
---@param boneIndex number
---@return vector3
function GetEntityBonePosition_2(entity, boneIndex) end

---@param entity Entity
---@param boneIndex number
---@return vector3
function GetEntityBoneRotation(entity, boneIndex) end

---@param entity Entity
---@param boneIndex number
---@return vector3
function GetEntityBoneRotationLocal(entity, boneIndex) end

---@param entity Entity
---@return boolean
function GetEntityCanBeDamaged(entity) end

---@param entity Entity
---@return boolean
function GetEntityCollisionDisabled(entity) end

---@param entity Entity
---@return boolean
function GetEntityCollisonDisabled(entity) end

---@param entity Entity
---@return vector3
function GetEntityForwardVector(entity) end

---@param entity Entity
---@return number
function GetEntityForwardX(entity) end

---@param entity Entity
---@return number
function GetEntityForwardY(entity) end

---@param bagName string
---@return number
function GetEntityFromStateBagName(bagName) end

---@param entity Entity
---@return number
function GetEntityHeading(entity) end

---@param entity Entity
---@return number
function GetEntityHeadingFromEulers(entity) end

---@param entity Entity
---@return number
function GetEntityHealth(entity) end

---@param entity Entity
---@param X number
---@param Y number
---@param Z number
---@param atTop boolean
---@param inWorldCoords boolean
---@return number
function GetEntityHeight(entity, X, Y, Z, atTop, inWorldCoords) end

---@param entity Entity
---@return number
function GetEntityHeightAboveGround(entity) end

---@param mapdata number
---@param entity Entity
---@return number
function GetEntityIndexFromMapdata(mapdata, entity) end

---@param cutsceneEntName string
---@param modelHash string|Hash
---@return number
function GetEntityIndexOfCutsceneEntity(cutsceneEntName, modelHash) end

---@param cutsceneEntName string
---@param modelHash string|Hash
---@return number
function GetEntityIndexOfRegisteredEntity(cutsceneEntName, modelHash) end

---@param explosionType number
---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param radius number
---@return number
function GetEntityInsideExplosionArea(explosionType, x1, y1, z1, x2, y2, z2, radius) end
