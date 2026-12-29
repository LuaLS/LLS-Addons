---@meta

---@param componentHash string|Hash
---@return number
function GetShopPedApparelForcedPropCount(componentHash) end

---@param componentHash string|Hash
---@return number
function GetShopPedApparelVariantComponentCount(componentHash) end

---@param propHash string|Hash
---@return number
function GetShopPedApparelVariantPropCount(propHash) end

---@param componentHash string|Hash
---@param outComponent? number
---@return number
function GetShopPedComponent(componentHash, outComponent) end

---@param p0 number
---@param p1? number
---@return number
function GetShopPedOutfit(p0, p1) end

---@param outfit string|Hash
---@param slot number
---@param outComponentVariant? number
---@return boolean
---@return number
function GetShopPedOutfitComponentVariant(outfit, slot, outComponentVariant) end

---@param p0 number
---@return number
function GetShopPedOutfitLocate(p0) end

---@param outfitHash string|Hash
---@param variantIndex number
---@param outPropVariant? number
---@return boolean
---@return number
function GetShopPedOutfitPropVariant(outfitHash, variantIndex, outPropVariant) end

---@param componentHash string|Hash
---@param outProp? number
---@return number
function GetShopPedProp(componentHash, outProp) end

---@param componentId number
---@param outComponent? number
---@return number
function GetShopPedQueryComponent(componentId, outComponent) end

---@param outfitIndex number
---@param outfit? number
---@return number
function GetShopPedQueryOutfit(outfitIndex, outfit) end

---@param componentId number
---@param outProp? number
---@return number
function GetShopPedQueryProp(componentId, outProp) end

---@param p0 boolean
---@return number
function GetSizeOfSaveData(p0) end

---@return number
function GetSnowLevel() end

---@return number
function GetSoundId() end

---@param netId number
---@return number
function GetSoundIdFromNetworkId(netId) end

---@return number
function GetStandardBlipEnumId() end

---@param bagName string
---@return any
function GetStateBagKeys(bagName) end

---@param _type string|Hash
---@param x number
---@param y number
---@param z number
---@return boolean
---@return number
function GetStateOfClosestDoorOfType(_type, x, y, z) end

---@param object Object
---@return number
function GetStateOfRayfireMapObject(object) end

---@param p0 string
---@return number
function GetStatusOfLoadMissionCreatorPhoto(p0) end

---@return number
function GetStatusOfMissionRepeatSave() end

---@return number
function GetStatusOfSaveHighQualityPhoto() end

---@param scanForSaving boolean
---@return number
function GetStatusOfSortedListOperation(scanForSaving) end

---@return number
function GetStatusOfTakeHighQualityPhoto() end

---@return number
function GetStatusOfTakeMissionCreatorPhoto() end

---@param p0 number
---@return number
function GetStatusOfTextureDownload(p0) end

---@return number
function GetStreamPlayTime() end

---@param x number
---@param y number
---@param z number
---@return number
---@return number
function GetStreetNameAtCoord(x, y, z) end

---@param hash string|Hash
---@return string
function GetStreetNameFromHashKey(hash) end

---@param submarine number
---@return number
function GetSubmarineCrushDepthWarningState(submarine) end

---@param submarine number
---@return boolean
function GetSubmarineIsBelowFirstCrushDepth(submarine) end

---@param submarine number
---@return boolean
function GetSubmarineIsUnderDesignDepth(submarine) end

---@param submarine number
---@return number
function GetSubmarineNumberOfAirLeaks(submarine) end

---@param nodeID number
---@return boolean
function GetSupportsGpsRouteFlag(nodeID) end

---@param sceneID number
---@return number
function GetSynchronizedScenePhase(sceneID) end

---@param sceneID number
---@return number
function GetSynchronizedSceneRate(sceneID) end

---@param ped Ped
---@param eventName string
---@return boolean
function GetTaskMoveNetworkEvent(ped, eventName) end

---@param ped Ped
---@param signalName string
---@return boolean
function GetTaskMoveNetworkSignalBool(ped, signalName) end

---@param ped Ped
---@param signalName string
---@return number
function GetTaskMoveNetworkSignalFloat(ped, signalName) end

---@param ped Ped
---@return string
function GetTaskMoveNetworkState(ped) end

---@param characterType number
---@param decorationIndex number
---@param outComponent? number
---@return boolean
---@return number
function GetTattooCollectionData(characterType, decorationIndex, outComponent) end

---@param characterType number
---@param decorationIndex number
---@param outComponent? number
---@return boolean
---@return number
function GetTattooShopDlcItemData(characterType, decorationIndex, outComponent) end

---@param character number
---@param collection number
---@param preset number
---@return number
function GetTattooShopDlcItemIndex(character, collection, preset) end

---@param collection string|Hash
---@param overlay string|Hash
---@return number
function GetTattooZone(collection, overlay) end

---@param ped Ped
---@return boolean
function GetTennisSwingAnimComplete(ped) end

---@param size number
---@param font number
---@return number
function GetTextScaleHeight(size, font) end

---@param x number
---@param y number
---@return number
function GetTextScreenLineCount(x, y) end

---@param p0 boolean
---@return number
function GetTextScreenWidth(p0) end

---@param text string
---@param position number
---@param length number
---@return string
function GetTextSubstring(text, position, length) end

---@param text string
---@param position number
---@param length number
---@param maxLength number
---@return string
function GetTextSubstringSafe(text, position, length, maxLength) end

---@param text string
---@param startPosition number
---@param endPosition number
---@return string
function GetTextSubstringSlice(text, startPosition, endPosition) end

---@param textureDict string
---@param textureName string
---@return vector3
function GetTextureResolution(textureDict, textureName) end

---@return number
function GetThisScriptHash() end

---@return string
function GetThisScriptName() end

---@param threadId number
---@return string
function GetThreadName(threadId) end

---@param jetpack number
---@return number
function GetThrusterSideRcsThrottle(jetpack) end

---@param jetpack number
---@return number
function GetThrusterThrottle(jetpack) end

---@param time number
---@return string
function GetTimeAsString(time) end

---@param vehicle Vehicle
---@param seat number
---@return number
function GetTimeBeforeVehicleWeaponReloadFinishes(vehicle, seat) end

---@param timeA number
---@param timeB number
---@return number
function GetTimeDifference(timeA, timeB) end

---@param ped Ped
---@param weaponHash string|Hash
---@return number
function GetTimeOfLastPedWeaponDamage(ped, weaponHash) end

---@param timeA number
---@param timeB number
---@return number
function GetTimeOffset(timeA, timeB) end

---@param vehicle Vehicle
---@return number
function GetTimePositionInRecording(vehicle) end

---@return number
function GetTimeSinceLastArrest() end

---@return number
function GetTimeSinceLastDeath() end

---@param padIndex number
---@return number
function GetTimeSinceLastInput(padIndex) end

---@param player Player
---@return number
function GetTimeSincePlayerDroveAgainstTraffic(player) end

---@param player Player
---@return number
function GetTimeSincePlayerDroveOnPavement(player) end

---@param player Player
---@return number
function GetTimeSincePlayerHitPed(player) end

---@param player Player
---@return number
function GetTimeSincePlayerHitVehicle(player) end

---@return number
function GetTimecycleModifierCount() end

---@return number
function GetTimecycleModifierIndex() end

---@param modifierName string
---@return number
function GetTimecycleModifierIndexByName(modifierName) end

---@param modifierIndex number
---@return string
function GetTimecycleModifierNameByIndex(modifierIndex) end

---@return number
function GetTimecycleModifierStrength() end

---@param modifierName string
---@param varName string
---@return boolean
---@return number
---@return number
function GetTimecycleModifierVar(modifierName, varName) end

---@param modifierName string
---@return number
function GetTimecycleModifierVarCount(modifierName) end

---@param modifierName string
---@param modifierVarIndex number
---@return string
function GetTimecycleModifierVarNameByIndex(modifierName, modifierVarIndex) end

---@return number
function GetTimecycleTransitionModifierIndex() end

---@return number
function GetTimecycleVarCount() end

---@param varIndex number
---@return number
function GetTimecycleVarDefaultValueByIndex(varIndex) end

---@param varIndex number
---@return string
function GetTimecycleVarNameByIndex(varIndex) end

---@return boolean
function GetTogglePausedRenderphasesStatus() end

---@param recording number
---@param script string
---@return number
function GetTotalDurationOfVehicleRecording(recording, script) end

---@param id number
---@return number
function GetTotalDurationOfVehicleRecordingId(id) end

---@return number
function GetTotalScInboxIds() end

---@return number
function GetTotalSuccessfulStuntJumps() end

---@param track number
---@return number
function GetTrackBrakingDistance(track) end

---@param track number
---@return number
function GetTrackMaxSpeed(track) end

---@param trackIndex number
---@param trackNode number
---@return boolean
---@return vector3
function GetTrackNodeCoords(trackIndex, trackNode) end

---@param trackIndex number
---@return number
function GetTrackNodeCount(trackIndex) end

---@param train number
---@return number
function GetTrainBackwardCarriage(train) end

---@param train number
---@param trailerNumber number
---@return number
function GetTrainCarriage(train, trailerNumber) end

---@param train number
---@return number
function GetTrainCarriageEngine(train) end

---@param train number
---@return number
function GetTrainCarriageIndex(train) end

---@param train number
---@return number
function GetTrainCruiseSpeed(train) end

---@param train number
---@return number
function GetTrainCurrentTrackNode(train) end

---@param train number
---@return boolean
function GetTrainDirection(train) end

---@param train number
---@return number
function GetTrainDoorCount(train) end

---@param train number
---@param doorIndex number
---@return number
function GetTrainDoorOpenRatio(train, doorIndex) end

---@param train number
---@return number
function GetTrainForwardCarriage(train) end

---@param train number
---@return number
function GetTrainSpeed(train) end

---@param train number
---@return number
function GetTrainState(train) end

---@param train number
---@return number
function GetTrainTrackIndex(train) end

---@param contentHash string|Hash
---@return number
function GetTunablesContentModifierId(contentHash) end

---@param index number
---@param spStat boolean
---@param charStat boolean
---@param character number
---@return number
function GetTupstatBoolHash(index, spStat, charStat, character) end

---@param index number
---@param spStat boolean
---@param charStat boolean
---@param character number
---@return number
function GetTupstatIntHash(index, spStat, charStat, character) end

---@return number
function GetTvChannel() end

---@return number
function GetTvVolume() end

---@param vehicle Vehicle
---@param wheelIndex number
---@return number
function GetTyreHealth(vehicle, wheelIndex) end

---@param vehicle Vehicle
---@param wheelIndex number
---@return number
function GetTyreWearMultiplier(vehicle, wheelIndex) end

---@return number
function GetUiLanguageId() end

---@return number
function GetUsedCreatorModelMemoryPercentage() end

---@return number
function GetUserLanguageId() end

---@return boolean
function GetUsingnightvision() end

---@return boolean
function GetUsingseethrough() end

---@return number
---@return number
---@return number
---@return number
---@return number
---@return number
function GetUtcTime() end

---@param componentHash string|Hash
---@param variantComponentIndex number
---@return number
---@return number
---@return number
function GetVariantComponent(componentHash, variantComponentIndex) end

---@param componentHash string|Hash
---@param variantPropIndex number
---@return number
---@return number
---@return number
function GetVariantProp(componentHash, variantPropIndex) end

---@param textLabel string
---@return number
function GetVariationChosenForScriptedLine(textLabel) end

---@param vehicle Vehicle
---@return number
function GetVehicleAcceleration(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleAlarmTimeLeft(vehicle) end

---@param cargobob number
---@return number
function GetVehicleAttachedToCargobob(cargobob) end

---@param entity Entity
---@return number
function GetVehicleAttachedToEntity(entity) end

---@param vehicle Vehicle
---@return number
function GetVehicleBodyHealth(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleBodyHealth_2(vehicle) end

---@param aircraft number
---@return number
function GetVehicleBombCount(aircraft) end
