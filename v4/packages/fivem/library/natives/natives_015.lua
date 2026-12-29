---@meta

---@param player Player
---@return Ped
function GetPlayerPedScriptIndex(player) end

---@param playerSrc string
---@param peerStatistic number
---@return number
function GetPlayerPeerStatistics(playerSrc, peerStatistic) end

---@param playerSrc string
---@return number
function GetPlayerPing(playerSrc) end

---@return number
function GetPlayerRadioStationGenre() end

---@return number
function GetPlayerRadioStationIndex() end

---@return string
function GetPlayerRadioStationName() end

---@param player Player
---@return number
function GetPlayerReserveParachuteModelOverride(player) end

---@param player Player
---@param index? number
---@return number
function GetPlayerReserveParachuteTintIndex(player, index) end

---@param player Player
---@return number
---@return number
---@return number
function GetPlayerRgbColour(player) end

---@param playerSrc string
---@return number
function GetPlayerRoutingBucket(playerSrc) end

---@param player Player
---@return number
function GetPlayerServerId(player) end

---@return number
function GetPlayerShortSwitchState() end

---@param player Player
---@return number
function GetPlayerSprintStaminaRemaining(player) end

---@param player Player
---@return number
function GetPlayerSprintTimeRemaining(player) end

---@param playerId Player
---@return number
function GetPlayerStamina(playerId) end

---@return number
function GetPlayerSwitchInterpOutCurrentTime() end

---@return number
function GetPlayerSwitchInterpOutDuration() end

---@return number
function GetPlayerSwitchJumpCutIndex() end

---@return number
function GetPlayerSwitchState() end

---@return number
function GetPlayerSwitchType() end

---@param player Player
---@param entity? Entity
---@return boolean
---@return number
function GetPlayerTargetEntity(player, entity) end

---@overload fun(playerSrc: string): number
---@param player Player
---@return number
function GetPlayerTeam(player) end

---@param playerSrc string
---@param lastPursuit boolean
---@return number
function GetPlayerTimeInPursuit(playerSrc, lastPursuit) end

---@param playerSrc string
---@return number
function GetPlayerTimeOnline(playerSrc) end

---@param playerSrc string
---@param index number
---@return string?
function GetPlayerToken(playerSrc, index) end

---@param player Player
---@return number
function GetPlayerUnderwaterTimeRemaining(player) end

---@param playerId Player
---@return number
function GetPlayerVehicleDamageModifier(playerId) end

---@param playerId Player
---@return number
function GetPlayerVehicleDefenseModifier(playerId) end

---@overload fun(playerSrc: string): vector3
---@param player Player
---@return vector3
function GetPlayerWantedCentrePosition(player) end

---@overload fun(playerSrc: string): number
---@param player Player
---@return number
function GetPlayerWantedLevel(player) end

---@overload fun(playerId: string): number
---@param playerId Player
---@return number
function GetPlayerWeaponDamageModifier(playerId) end

---@overload fun(playerId: string): number
---@param playerId Player
---@return number
function GetPlayerWeaponDefenseModifier(playerId) end

---@overload fun(playerId: string): number
---@param playerId Player
---@return number
function GetPlayerWeaponDefenseModifier_2(playerId) end

---@return number
function GetPlayersLastVehicle() end

---@param x number
---@param y number
---@param z number
---@param p3 number
---@return boolean
---@return vector3
function GetPointOnRoadSide(x, y, z, p3) end

---@param bStartAtPlayerPos boolean
---@param fDistanceAlongRoute number
---@param slotType number
---@return boolean
---@return vector3
function GetPosAlongGpsTypeRoute(bStartAtPlayerPos, fDistanceAlongRoute, slotType) end

---@param vehicle Vehicle
---@return number
function GetPositionInRecording(vehicle) end

---@param recording number
---@param time number
---@param script string
---@return vector3
function GetPositionOfVehicleRecordingAtTime(recording, time, script) end

---@param id number
---@param time number
---@return vector3
function GetPositionOfVehicleRecordingIdAtTime(id, time) end

---@return number
---@return number
---@return number
---@return number
---@return number
---@return number
function GetPosixTime() end

---@return number
function GetPowerSavingModeDuration() end

---@return number
function GetPrevWeatherType() end

---@return number
function GetPrevWeatherTypeHashName() end

---@param profileSetting number
---@return number
function GetProfileSetting(profileSetting) end

---@param ped Ped
---@param weaponHash string|Hash
---@param distance number
---@param ownedByPlayer boolean
---@return boolean
---@return vector3
---@return number
function GetProjectileNearPed(ped, weaponHash, distance, ownedByPlayer) end

---@param ped Ped
---@param weaponHash string|Hash
---@param distance number
---@param ownedByPlayer boolean
---@return boolean
---@return vector3
function GetProjectileNearPedCoords(ped, weaponHash, distance, ownedByPlayer) end

---@param outfit string|Hash
---@param slot number
---@param outComponentVariant? number
---@return boolean
---@return number
function GetPropFromOutfit(outfit, slot, outComponentVariant) end

---@param index number
---@param spStat boolean
---@param charStat boolean
---@param character number
---@return number
function GetPstatBoolHash(index, spStat, charStat, character) end

---@param index number
---@param spStat boolean
---@param charStat boolean
---@param character number
---@return number
function GetPstatIntHash(index, spStat, charStat, character) end

---@param stationIndex number
---@return string
function GetRadioStationName(stationIndex) end

---@return number
function GetRainLevel() end

---@return boolean
function GetRandomEventFlag() end

---@param startRange number
---@param endRange number
---@return number
function GetRandomFloatInRange(startRange, endRange) end

---@param startRange number
---@param endRange number
---@return number
function GetRandomIntInRange(startRange, endRange) end

---@param startRange number
---@param endRange number
---@return number
function GetRandomIntInRange_2(startRange, endRange) end

---@param x number
---@param y number
---@param z number
---@param xRadius number
---@param yRadius number
---@param zRadius number
---@param pedType number
---@return number
function GetRandomPedAtCoord(x, y, z, xRadius, yRadius, zRadius, pedType) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@return number
function GetRandomVehicleBackBumperInSphere(p0, p1, p2, p3, p4, p5, p6) end

---@return number
function GetRandomVehicleDensityMultiplier() end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@return number
function GetRandomVehicleFrontBumperInSphere(p0, p1, p2, p3, p4, p5, p6) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param modelHash string|Hash
---@param flags number
---@return number
function GetRandomVehicleInSphere(x, y, z, radius, modelHash, flags) end

---@param p0 boolean
---@return number
---@return number
function GetRandomVehicleModelInMemory(p0) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param p4 boolean
---@param p5 boolean
---@param p6 boolean
---@return boolean
---@return vector3
---@return number
function GetRandomVehicleNode(x, y, z, radius, p4, p5, p6) end

---@param shapeTestHandle number
---@return number
---@return boolean
---@return vector3
---@return vector3
---@return number
function GetRaycastResult(shapeTestHandle) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param name string
---@return number
function GetRayfireMapObject(x, y, z, radius, name) end

---@param object Object
---@return number
function GetRayfireMapObjectAnimPhase(object) end

---@param group1 string|Hash
---@param group2 string|Hash
---@return number
function GetRelationshipBetweenGroups(group1, group2) end

---@param ped1 number
---@param ped2 number
---@return number
function GetRelationshipBetweenPeds(ped1, ped2) end

---@param vehicle Vehicle
---@return number
function GetRemainingNitrousDuration(vehicle) end

---@param size number
---@param font number
---@return number
function GetRenderedCharacterHeight(size, font) end

---@return Cam
function GetRenderingCam() end

---@param index number
---@return number
function GetReplayStatAtIndex(index) end

---@return number
function GetReplayStatCount() end

---@return number
function GetReplayStatMissionType() end

---@return boolean
function GetRequestingnightvision() end

---@param findIndex number
---@return string?
function GetResourceByFindIndex(findIndex) end

---@param resource string
---@return any
function GetResourceCommands(resource) end

---@param key string
---@return number
function GetResourceKvpFloat(key) end

---@param key string
---@return number
function GetResourceKvpInt(key) end

---@param resourceName string
---@param metadataKey string
---@param index number
---@return string
function GetResourceMetadata(resourceName, metadataKey, index) end

---@param resourceName string
---@return string
function GetResourcePath(resourceName) end

---@param resourceName string
---@return string
function GetResourceState(resourceName) end

---@param x number
---@param y number
---@param z number
---@param heading number
---@return boolean
---@return vector3
function GetRoadBoundaryUsingHeading(x, y, z, heading) end

---@param x number
---@param y number
---@param z number
---@param heading number
---@return boolean
---@return vector3
function GetRoadSidePointWithHeading(x, y, z, heading) end

---@return number
function GetRoomKeyForGameViewport() end

---@param entity Entity
---@return number
function GetRoomKeyFromEntity(entity) end

---@return number
function GetRoomKeyFromGameplayCam() end

---@param p0 number
---@return string
function GetRootContentId(p0) end

---@param rope number
---@return number
function GetRopeFlags(rope) end

---@param ropeId number
---@return vector3
function GetRopeLastVertexCoord(ropeId) end

---@param ropeId number
---@return number
function GetRopeLength(ropeId) end

---@param rope number
---@return number
function GetRopeLengthChangeRate(rope) end

---@param rope number
---@return number
function GetRopeTimeMultiplier(rope) end

---@param rope number
---@return number
function GetRopeUpdateOrder(rope) end

---@param ropeId number
---@param vertex number
---@return vector3
function GetRopeVertexCoord(ropeId, vertex) end

---@param ropeId number
---@return number
function GetRopeVertexCount(ropeId) end

---@param recording number
---@param time number
---@param script string
---@return vector3
function GetRotationOfVehicleRecordingAtTime(recording, time, script) end

---@param id number
---@param time number
---@return vector3
function GetRotationOfVehicleRecordingIdAtTime(id, time) end

---@param tex number
---@return number
function GetRuntimeTextureHeight(tex) end

---@param tex number
---@return number
function GetRuntimeTexturePitch(tex) end

---@param tex number
---@return number
function GetRuntimeTextureWidth(tex) end

---@param x number
---@param y number
---@param z number
---@param onlyOnPavement boolean
---@param flags number
---@return boolean
---@return vector3
function GetSafeCoordForPed(x, y, z, onlyOnPavement, flags) end

---@param x number
---@param y number
---@param z number
---@param p3 number
---@param p4 number
---@return vector3
function GetSafePickupCoords(x, y, z, p3, p4) end

---@return number
function GetSafeZoneSize() end

---@param scaleformHandle number
---@return boolean
---@return boolean
---@return number
---@return number
---@return number
function GetScaleformMovieCursorSelection(scaleformHandle) end

---@param method_return number
---@return boolean
function GetScaleformMovieFunctionReturnBool(method_return) end

---@param method_return number
---@return number
function GetScaleformMovieFunctionReturnInt(method_return) end

---@param method_return number
---@return string
function GetScaleformMovieFunctionReturnString(method_return) end

---@param methodReturn number
---@return boolean
function GetScaleformMovieMethodReturnValueBool(methodReturn) end

---@param method_return number
---@return number
function GetScaleformMovieMethodReturnValueInt(method_return) end

---@param method_return number
---@return string
function GetScaleformMovieMethodReturnValueString(method_return) end

---@return number
function GetScenarioPedDensityMultiplier() end

---@return number
---@return number
function GetScreenActiveResolution() end

---@param physicalAspect boolean
---@return number
function GetScreenAspectRatio(physicalAspect) end

---@param worldX number
---@param worldY number
---@param worldZ number
---@return boolean
---@return number
---@return number
function GetScreenCoordFromWorldCoord(worldX, worldY, worldZ) end

---@param effectName string
---@return boolean
function GetScreenEffectIsActive(effectName) end

---@return number
---@return number
function GetScreenResolution() end

---@return number
function GetScreenblurFadeCurrentTime() end

---@param x number
---@param y number
---@return number
---@return number
function GetScriptGfxPosition(x, y) end

---@param ped Ped
---@param taskHash string|Hash
---@return number
function GetScriptTaskStatus(ped, taskHash) end

---@param coverpoint number
---@return vector3
function GetScriptedCoverPointCoords(coverpoint) end

---@param ped Ped
---@return number
function GetSeatPedIsTryingToEnter(ped) end

---@param ped Ped
---@return number
function GetSeatPedIsUsing(ped) end

---@param ped Ped
---@return Hash
function GetSelectedPedWeapon(ped) end

---@param ped Ped
---@return number
function GetSequenceProgress(ped) end

---@param shapeTestHandle number
---@return number
---@return boolean
---@return vector3
---@return vector3
---@return number
function GetShapeTestResult(shapeTestHandle) end

---@param shapeTestHandle number
---@return number
---@return boolean
---@return vector3
---@return vector3
---@return number
---@return number
function GetShapeTestResultEx(shapeTestHandle) end

---@param shapeTestHandle number
---@return number
---@return boolean
---@return vector3
---@return vector3
---@return number
---@return number
function GetShapeTestResultIncludingMaterial(shapeTestHandle) end

---@param componentHash string|Hash
---@return number
function GetShopPedApparelForcedComponentCount(componentHash) end
