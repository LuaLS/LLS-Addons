---@meta

---@param amount number
function ReserveNetworkMissionObjects(amount) end

---@param amount number
function ReserveNetworkMissionPeds(amount) end

---@param amount number
function ReserveNetworkMissionVehicles(amount) end

---@param numFrames number
function ResetAdaptation(numFrames) end

function ResetAiMeleeWeaponDamageModifier() end

function ResetAiWeaponDamageModifier() end

function ResetBenchmarkRecording() end

function ResetCurrentIntensity() end

function ResetDeepOceanScaler() end

function ResetDispatchIdealSpawnDistance() end

function ResetDispatchSpawnBlockingAreas() end

function ResetDispatchSpawnLocation() end

---@param p0 number
function ResetDispatchTimeBetweenSpawnAttempts(p0) end

function ResetEditorValues() end

---@param entity Entity
function ResetEntityAlpha(entity) end

function ResetEntityDrawOutlineRenderTechnique() end

function ResetExclusiveScenarioGroup() end

function ResetExtraTimecycleModifierStrength() end

function ResetFlyThroughWindscreenParams() end

function ResetGhostedEntityAlpha() end

---@param flagIndex number
function ResetGlobalActionscriptFlag(flagIndex) end

---@param groupHandle number
function ResetGroupFormationDefaultSpacing(groupHandle) end

---@param id number
function ResetHudComponentValues(id) end

function ResetInputMappingScheme() end

function ResetLocalplayerState() end

---@param index number
function ResetMapZoomDataLevel(index) end

---@param mapDataHash number
---@param entityInternalIdx number
---@return boolean
function ResetMapdataEntityMatrix(mapDataHash, entityInternalIdx) end

---@param name string
function ResetParticleFxAssetOldToNew(name) end

---@param name string
function ResetParticleFxOverride(name) end

function ResetPausedRenderphases() end

---@param ped Ped
function ResetPedAudioFlags(ped) end

---@param ped Ped
function ResetPedInVehicleContext(ped) end

---@param ped Ped
function ResetPedLastVehicle(ped) end

---@param modelHash string|Hash
function ResetPedModelPersonality(modelHash) end

---@param ped Ped
---@param transitionSpeed number
function ResetPedMovementClipset(ped, transitionSpeed) end

---@param ped Ped
---@param flags number
function ResetPedRagdollBlockingFlags(ped, flags) end

---@param ped Ped
function ResetPedRagdollTimer(ped) end

---@param ped Ped
function ResetPedStrafeClipset(ped) end

---@param ped Ped
function ResetPedVisibleDamage(ped) end

---@param ped Ped
function ResetPedWeaponMovementClipset(ped) end

---@param player Player
function ResetPlayerArrestState(player) end

---@param player Player
function ResetPlayerInputGait(player) end

---@param player Player
function ResetPlayerStamina(player) end

function ResetReticuleValues() end

function ResetScenarioGroupsEnabled() end

function ResetScenarioTypesEnabled() end

function ResetScriptGfxAlign() end

---@param player Player
---@param normalizedValue number
---@param p2 boolean
function ResetSpecialAbilityControlsCinematic(player, normalizedValue, p2) end

function ResetTrevorRage() end

---@param vehicle Vehicle
function ResetVehiclePedsCanStandOnTopFlag(vehicle) end

---@param vehicle Vehicle
function ResetVehicleStartupRevSound(vehicle) end

---@param vehicle Vehicle
---@param nullAttributes number
function ResetVehicleStuckTimer(vehicle, nullAttributes) end

---@param vehicle Vehicle
---@param toggle boolean
function ResetVehicleWheels(vehicle, toggle) end

---@param player Player
function ResetWantedLevelDifficulty(player) end

function ResetWater() end

function ResetWavesIntensity() end

function ResetWorldBoundaryForPlayer() end

---@param zoom number
function RespondingAsTemp(zoom) end

---@param menuHash string|Hash
---@param highlightedTab number
function RestartFrontendMenu(menuHash, highlightedTab) end

function RestartGame() end

function RestartScriptedConversation() end

---@param player Player
---@param percentage number
function RestorePlayerStamina(player, percentage) end

---@param ped Ped
function ResurrectPed(ped) end

---@param cargobob number
function RetractCargobobHook(cargobob) end

---@param p0 number
---@return number
function ReturnTwo(p0) end

---@return number
function ReturnZero() end

---@param ped Ped
function ReviveInjuredPed(ped) end

---@return string
function RockstarMessageGetString() end

---@param vehicle Vehicle
---@param windowIndex number
function RollDownWindow(vehicle, windowIndex) end

---@param vehicle Vehicle
function RollDownWindows(vehicle) end

---@param vehicle Vehicle
---@param windowIndex number
function RollUpWindow(vehicle, windowIndex) end

---@return boolean
function RopeAreTexturesLoaded() end

---@param ropeId number
function RopeConvertToSimple(ropeId) end

---@param toggle boolean
---@return number
function RopeDrawShadowEnabled(toggle) end

---@param ropeId number
---@param length number
function RopeForceLength(ropeId, length) end

---@param ropeId number
---@return number
function RopeGetDistanceBetweenEnds(ropeId) end

function RopeLoadTextures() end

---@param ropeId number
---@param length number
function RopeResetLength(ropeId, length) end

---@param ropeId number
---@param p1 number
function RopeSetUpdateOrder(ropeId, p1) end

---@param ropeId number
function RopeSetUpdatePinverts(ropeId) end

function RopeUnloadTextures() end

---@param value number
---@return number
function Round(value) end

function SaveBenchmarkRecording() end

---@param unused number
---@return boolean
function SaveHighQualityPhoto(unused) end

---@return boolean
function SaveRecordingClip() end

---@param resourceName string
---@param fileName string
---@param data string
---@param dataLength number
---@return boolean
function SaveResourceFile(resourceName, fileName, data, dataLength) end

function ScEmailMessageClearRecipList() end

---@param networkHandle number
function ScEmailMessagePushGamerToRecipList(networkHandle) end

---@param name string
---@return boolean
function ScGamerdataGetBool(name) end

---@param name string
---@param outValue? number
---@return boolean
---@return number
function ScGamerdataGetFloat(name, outValue) end

---@param name string
---@param outValue? number
---@return boolean
---@return number
function ScGamerdataGetInt(name, outValue) end

---@param token number
---@return boolean
function ScGetCheckStringStatus(token) end

---@param achievement number
---@return boolean
function ScGetHasAchievementBeenPassed(achievement) end

---@param name string
---@return boolean
function ScGetIsProfileAttributeSet(name) end

---@return string
function ScGetNickname() end

---@param token number
---@return boolean
function ScHasCheckStringTaskCompleted(token) end

---@param offset number
---@param limit number
function ScInboxGetEmails(offset, limit) end

---@param msgIndex number
---@return boolean
function ScInboxGetMessageIsReadAtIndex(msgIndex) end

---@param msgIndex number
---@return number
function ScInboxGetMessageTypeAtIndex(msgIndex) end

---@return number
function ScInboxGetTotalNumMessages() end

---@param p0 number
---@return boolean
function ScInboxMessageDoApply(p0) end

---@param index number
---@param outData? number
---@return boolean
---@return number
function ScInboxMessageGetBountyData(index, outData) end

---@param p0 number
---@param p1 string
---@return boolean
function ScInboxMessageGetDataBool(p0, p1) end

---@param p0 number
---@param context string
---@param out? number
---@return boolean
---@return number
function ScInboxMessageGetDataInt(p0, context, out) end

---@param p0 number
---@param context string
---@param out string
---@return boolean
function ScInboxMessageGetDataString(p0, context, out) end

---@param p0 number
---@return string
function ScInboxMessageGetString(p0) end

---@param p0 number
---@param p1? number
---@return boolean
---@return number
function ScInboxMessageGetUgcdata(p0, p1) end

---@param msgIndex number
---@return number
function ScInboxMessageInit(msgIndex) end

---@param p0 number
---@return boolean
function ScInboxMessagePop(p0) end

---@param p0 number
---@return boolean
function ScInboxMessagePush(p0) end

---@param networkHandle number
function ScInboxMessagePushGamerToEventRecipList(networkHandle) end

---@param data string
---@return boolean
function ScInboxMessageSendBountyPresenceEvent(data) end

---@param data string
function ScInboxMessageSendUgcStatUpdateEvent(data) end

---@param plateText string
---@param plateData string
---@param tokenOut? number
---@return boolean
---@return number
function ScLicenseplateAdd(plateText, plateData, tokenOut) end

---@param token number
---@return boolean
function ScLicenseplateGetAddIsPending(token) end

---@param token number
---@return number
function ScLicenseplateGetAddStatus(token) end

---@param token number
---@return number
function ScLicenseplateGetCount(token) end

---@param token number
---@return boolean
function ScLicenseplateGetIsvalidIsPending(token) end

---@param token number
---@return number
function ScLicenseplateGetIsvalidStatus(token) end

---@param token number
---@param plateIndex number
---@return string
function ScLicenseplateGetPlate(token, plateIndex) end

---@param token number
---@param plateIndex number
---@return string
function ScLicenseplateGetPlateData(token, plateIndex) end

---@param plateText string
---@param tokenOut? number
---@return boolean
---@return number
function ScLicenseplateIsvalid(plateText, tokenOut) end

---@param oldPlateText string
---@param newPlateText string
---@param plateData string
---@return boolean
function ScLicenseplateSetPlateData(oldPlateText, newPlateText, plateData) end

---@return boolean
function ScPresenceAttrSetFloat() end

---@param attrHash string|Hash
---@param value number
---@return boolean
function ScPresenceAttrSetInt(attrHash, value) end

---@param attrHash string|Hash
---@param value string
---@return boolean
function ScPresenceAttrSetString(attrHash, value) end

---@param _string string
---@param token? number
---@return boolean
---@return number
function ScProfanityCheckString(_string, token) end

---@param _string string
---@param token? number
---@return boolean
---@return number
function ScProfanityCheckUgcString(_string, token) end
