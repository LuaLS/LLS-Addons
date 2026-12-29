---@meta

---@param eventGroup number
---@param eventDataSize number
---@param playerBits number
---@return number
function TriggerScriptEvent_2(eventGroup, eventDataSize, playerBits) end

---@param eventName string
---@param eventPayload string
---@param payloadLength number
function TriggerServerEventInternal(eventName, eventPayload, payloadLength) end

---@param vehicle Vehicle
function TriggerSiren(vehicle) end

---@param posX number
---@param posY number
---@param posZ number
---@param radius number
---@param p4 number
function TriggerSonarBlip(posX, posY, posZ, radius, p4) end

---@param vehicle Vehicle
---@param seat number
---@param ped Ped
---@return boolean
function TriggerVehicleWeaponReload(vehicle, seat, ped) end

function UgcCancelQuery() end

function UgcClearCreateResult() end

function UgcClearModifyResult() end

function UgcClearOfflineQuery() end

function UgcClearQueryResults() end

---@return boolean
---@return number
---@return number
function UgcCopyContent() end

---@param data string
---@param dataCount number
---@param contentName string
---@param description string
---@param tagsCsv string
---@param contentTypeName string
---@param publish boolean
---@return boolean
function UgcCreateContent(data, dataCount, contentName, description, tagsCsv, contentTypeName, publish) end

---@param contentName string
---@param description string
---@param tagsCsv string
---@param contentTypeName string
---@param publish boolean
---@return boolean
function UgcCreateMission(contentName, description, tagsCsv, contentTypeName, publish) end

---@return number
function UgcDidGetSucceed() end

---@param p0 number
---@param p1 number
---@return boolean
---@return number
---@return number
function UgcGetBookmarkedContent(p0, p1) end

---@param p0 number
---@param p1 number
---@return string
function UgcGetCachedDescription(p0, p1) end

---@param p0 number
---@param p1 number
---@return string
function UgcGetCloudPath(p0, p1) end

---@param p0 number
---@return number
function UgcGetContentCategory(p0) end

---@param p0 number
---@return number
function UgcGetContentDescriptionHash(p0) end

---@param p0 number
---@param p1 number
---@return number
function UgcGetContentFileVersion(p0, p1) end

---@param p0 number
---@return boolean
function UgcGetContentHasPlayerBookmarked(p0) end

---@param p0 number
---@return boolean
function UgcGetContentHasPlayerRecord(p0) end

---@return number
function UgcGetContentHash() end

---@param p0 number
---@return string
function UgcGetContentId(p0) end

---@param p0 number
---@return boolean
function UgcGetContentIsPublished(p0) end

---@param p0 number
---@return boolean
function UgcGetContentIsVerified(p0) end

---@param p0 number
---@return number
function UgcGetContentLanguage(p0) end

---@param p0 number
---@return string
function UgcGetContentName(p0) end

---@return number
function UgcGetContentNum() end

---@param p0 number
---@param p1 number
---@return string
function UgcGetContentPath(p0, p1) end

---@param p0 number
---@param p1 number
---@return number
function UgcGetContentRating(p0, p1) end

---@param p0 number
---@param p1 number
---@return number
function UgcGetContentRatingCount(p0, p1) end

---@param p0 number
---@param p1 number
---@return number
function UgcGetContentRatingNegativeCount(p0, p1) end

---@param p0 number
---@param p1 number
---@return number
function UgcGetContentRatingPositiveCount(p0, p1) end

---@return number
function UgcGetContentTotal() end

---@param p0 number
---@param p1? number
---@return number
function UgcGetContentUpdatedDate(p0, p1) end

---@param p0 number
---@return string
function UgcGetContentUserId(p0) end

---@param p0 number
---@return string
function UgcGetContentUserName(p0) end

---@return string
function UgcGetCreateContentId() end

---@return number
function UgcGetCreateResult() end

---@return number
function UgcGetCreatorNum() end

---@param p0 number
---@param p1 number
---@param p2 number
---@return boolean
---@return number
---@return number
function UgcGetCrewContent(p0, p1, p2) end

---@param p0 number
---@param p1 number
---@return boolean
---@return number
---@return number
function UgcGetFriendContent(p0, p1) end

---@param p0 number
---@param p1 number
---@param p2 number
---@return boolean
---@return number
---@return number
function UgcGetGetByCategory(p0, p1, p2) end

---@return number
function UgcGetModifyResult() end

---@param p0 number
---@param p1 number
---@return boolean
---@return number
---@return number
function UgcGetMyContent(p0, p1) end

---@return number
function UgcGetQueryResult() end

---@param p0 number
---@return string
function UgcGetRootContentId(p0) end

---@return boolean
function UgcHasCreateFinished() end

---@return boolean
function UgcHasGetFinished() end

---@return boolean
function UgcHasModifyFinished() end

---@return boolean
function UgcIsGetting() end

---@param p0 number
---@return boolean
function UgcIsLanguageSupported(p0) end

---@param p0 number
---@return boolean
function UgcPoliciesMakePrivate(p0) end

---@param contentId string
---@param baseContentId string
---@param contentTypeName string
---@return boolean
function UgcPublish(contentId, baseContentId, contentTypeName) end

---@param contentId string
---@param latestVersion boolean
---@param contentTypeName string
---@return boolean
function UgcQueryByContentId(contentId, latestVersion, contentTypeName) end

---@param count number
---@param latestVersion boolean
---@param contentTypeName string
---@return boolean
---@return number
function UgcQueryByContentIds(count, latestVersion, contentTypeName) end

---@param p0 number
---@param p1 number
---@param p3 number
---@param p4 number
---@param p5 number
---@return boolean
---@return number
function UgcQueryMyContent(p0, p1, p3, p4, p5) end

---@param offset number
---@param count number
---@param contentTypeName string
---@param p3 number
---@return boolean
function UgcQueryRecentlyCreatedContent(offset, count, contentTypeName, p3) end

---@param p0 number
---@return number
function UgcRequestCachedDescription(p0) end

---@param p0 number
---@param p1 number
---@return number
function UgcRequestContentDataFromIndex(p0, p1) end

---@param contentTypeName string
---@param contentId string
---@param p2 number
---@param p3 number
---@param p4 number
---@return number
function UgcRequestContentDataFromParams(contentTypeName, contentId, p2, p3, p4) end

---@param contentId string
---@param bookmarked boolean
---@param contentTypeName string
---@return boolean
function UgcSetBookmarked(contentId, bookmarked, contentTypeName) end

---@param p1 boolean
---@return boolean
---@return number
---@return number
function UgcSetDeleted(p1) end

---@param contentId string
---@param rating number
---@param contentTypeName string
---@return boolean
function UgcSetPlayerData(contentId, rating, contentTypeName) end

---@param p0 boolean
function UgcSetQueryDataFromOffline(p0) end

---@param p1 number
---@param p2 number
---@param p3 number
---@param p5 boolean
---@return number
---@return number
---@return number
function UgcTextureDownloadRequest(p1, p2, p3, p5) end

---@param contentId string
---@param dataCount number
---@param contentName string
---@param description string
---@param tagsCsv string
---@param contentTypeName string
---@return boolean
---@return number
function UgcUpdateContent(contentId, dataCount, contentName, description, tagsCsv, contentTypeName) end

---@param contentId string
---@param contentName string
---@param description string
---@param tagsCsv string
---@param contentTypeName string
---@return boolean
function UgcUpdateMission(contentId, contentName, description, tagsCsv, contentTypeName) end

---@return boolean
function Ui3dsceneIsAvailable() end

---@param presetName string
---@return boolean
function Ui3dscenePushPreset(presetName) end

---@return boolean
function UiIsSingleplayerPauseMenuActive() end

---@return boolean
function UiStartedEndUserBenchmark() end

---@param name string|Hash
---@param eventType number
function UnblockDecisionMakerEvent(name, eventType) end

---@param groupName string
function UnblockSpeechContextGroup(groupName) end

---@param ped Ped
function UncuffPed(ped) end

---@param decalType number
function UndoDecalTextureOverride(decalType) end

---@param radioStation string
function UnfreezeRadioStation(radioStation) end

---@param x number
---@param y number
---@param z number
---@param typeHash string|Hash
---@return number
function UnkGetInteriorAtCoords(x, y, z, typeHash) end

---@param name string
---@param p1 number
function UnloadCloudHat(name, p1) end

---@param hash string|Hash
function UnloadContentChangeSetGroup(hash) end

function UnlockMinimapAngle() end

function UnlockMinimapPosition() end

---@param newsStory number
function UnlockMissionNewsStory(newsStory) end

---@param radioStation string
---@param trackListName string
function UnlockRadioStationTrackList(radioStation, trackListName) end

---@param decalType number
function UnpatchDecalDiffuseMap(decalType) end

---@param vehicle Vehicle
function UnpausePlaybackRecordedVehicle(vehicle) end

---@param interior number
function UnpinInterior(interior) end

---@param ropeId number
---@param vertex number
function UnpinRopeVertex(ropeId, vertex) end

---@param id number
function UnregisterPedheadshot(id) end

---@param callbackType string
function UnregisterRawNuiCallback(callbackType) end

function UnregisterScriptWithAudio() end

function UnrequestTennisBanks() end

---@param entity Entity
function UpdateLightsOnEntity(entity) end

---@param allowTrackReprioritization boolean
function UpdateLsur(allowTrackReprioritization) end

---@param mapdata number
---@param entity Entity
---@param entityDef any
function UpdateMapdataEntity(mapdata, entity, entityDef) end

---@param object Object
---@param posX number
---@param posY number
---@param posZ number
---@param scaleX number
---@param scaleY number
---@param scaleZ number
---@param heading number
---@param flags number
function UpdateNavmeshBlockingObject(object, posX, posY, posZ, scaleX, scaleY, scaleZ, heading, flags) end

---@return number
function UpdateOnscreenKeyboard() end

---@param ped Ped
---@param shapeMix number
---@param skinMix number
---@param thirdMix number
function UpdatePedHeadBlendData(ped, shapeMix, skinMix, thirdMix) end

---@param player Player
---@return boolean
function UpdatePlayerTeleport(player) end

---@param soundId number
---@param x number
---@param y number
---@param z number
function UpdateSoundCoord(soundId, x, y, z) end

---@param statHash string|Hash
---@param value number
---@param p2 number
function UpdateStatFloat(statHash, value, p2) end

---@param statHash string|Hash
---@param value number
---@param p2 number
function UpdateStatInt(statHash, value, p2) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 boolean
function UpdateTaskAimGunScriptedTarget(p0, p1, p2, p3, p4, p5) end

---@param ped Ped
---@param duration number
function UpdateTaskHandsUpDuration(ped, duration) end

---@param ped Ped
---@param entity Entity
function UpdateTaskSweepAimEntity(ped, entity) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function UpdateTaskSweepAimPosition(p0, p1, p2, p3) end

---@param allowTrackReprioritization boolean
function UpdateUnlockableDjRadioTracks(allowTrackReprioritization) end

---@param p0 boolean
function UseFakeMpCash(p0) end

---@param ped Ped
---@param useSweetner boolean
---@param soundSetHash string|Hash
function UseFootstepScriptSweeteners(ped, useSweetner, soundSetHash) end

---@param toggle number
function UseFreemodeMapBehavior(toggle) end

---@param name string
function UseParticleFxAsset(name) end

---@param name string
function UseParticleFxAssetNextCall(name) end

---@param toggle boolean
function UsePlayerColourInsteadOfTeamColour(toggle) end

---@param vehicles boolean
---@param peds boolean
function UseScriptCamForAmbientPopulationOriginThisFrame(vehicles, peds) end

---@param vehicle Vehicle
---@param sirenAsHorn boolean
function UseSirenAsHorn(vehicle, sirenAsHorn) end

function UseStuntCameraThisFrame() end

function UseVehicleCamStuntSettingsThisUpdate() end

---@param name string
---@param p1 boolean
---@param p2 number
---@param p3 number
function UseWaypointRecordingAsAssistedMovementRoute(name, p1, p2, p3) end

---@param toggle boolean
function UsingMissionCreator(toggle) end

---@param p0 number
---@return boolean
function UsingNetworkWeapontype(p0) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@return number
function Vdist(x1, y1, z1, x2, y2, z2) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@return number
function Vdist2(x1, y1, z1, x2, y2, z2) end

---@param vehicle Vehicle
---@return number
function VehToNet(vehicle) end

---@param plane number
---@return boolean
function VehicleHasLandingGear(plane) end

---@param vehicle Vehicle
---@param modelHash string|Hash
function VehicleSetCustomParachuteModel(vehicle, modelHash) end

---@param vehicle Vehicle
---@param textureVariation number
function VehicleSetCustomParachuteTexture(vehicle, textureVariation) end

---@param vehicle Vehicle
---@param speed number
function VehicleWaypointPlaybackOverrideSpeed(vehicle, speed) end
