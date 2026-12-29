---@meta

---@param tunableContext string|Hash
---@param tunableName string|Hash
---@param defaultValue boolean
---@return boolean
function NetworkTryAccessTunableBoolHash(tunableContext, tunableName, defaultValue) end

---@param p0 number
---@param p1 number
function NetworkUgcNav(p0, p1) end

---@param netSceneId number
---@return number
function NetworkUnlinkNetworkedSynchronisedScene(netSceneId) end

---@param entity Entity
function NetworkUnregisterNetworkedEntity(entity) end

---@return boolean
function NetworkUpdateLoadScene() end

function NetworkUpdatePlayerScars() end

---@param netID number
---@param toggle boolean
function NetworkUseHighPrecisionBlending(netID, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function NetworkUseHighPrecisionVehicleBlending(vehicle, toggle) end

---@param entity Entity
function NetworkUseLogarithmicBlendingThisFrame(entity) end

---@param globalPtr number
function NetworkVoiceConnectToPlayer(globalPtr) end

---@param p0 number
---@return boolean
function NetworkXAffectsGamers(p0) end

---@param posX number
---@param posY number
---@param posZ number
---@param offsetX number
---@param offsetY number
---@param offsetZ number
---@param radius number
---@param p7 number
---@return boolean
function NewLoadSceneStart(posX, posY, posZ, offsetX, offsetY, offsetZ, radius, p7) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param p4 number
---@return boolean
function NewLoadSceneStartSphere(x, y, z, radius, p4) end

function NewLoadSceneStop() end

---@param fontBitField number
function NextOnscreenKeyboardResultWillDisplayUsingTheseFonts(fontBitField) end

---@param crewTypeIsPrivate boolean
---@param crewTagContainsRockstar boolean
---@param rank number
---@param hasFounderStatus boolean
---@param isImportant boolean
---@param clanHandle number
---@param r number
---@param g number
---@param b number
---@return number
---@return number
function NotificationSendApartmentInvite(crewTypeIsPrivate, crewTagContainsRockstar, rank, hasFounderStatus, isImportant, clanHandle, r, g, b) end

---@param crewTypeIsPrivate boolean
---@param crewTagContainsRockstar boolean
---@param rank number
---@param isLeader boolean
---@param isImportant boolean
---@param clanHandle number
---@param gamerStr string
---@param r number
---@param g number
---@param b number
---@return number
---@return number
function NotificationSendClanInvite(crewTypeIsPrivate, crewTagContainsRockstar, rank, isLeader, isImportant, clanHandle, gamerStr, r, g, b) end

---@param unused number
---@return boolean
---@return boolean
function Nullify(unused) end

---@param object Object
---@return number
function ObjToNet(object) end

---@param contextHash string|Hash
function ObjectDecalToggle(contextHash) end

---@param key string
---@return number
---@return number
function ObjectValueAddArray(key) end

---@param key string
---@param value boolean
---@return number
function ObjectValueAddBoolean(key, value) end

---@param key string
---@param value number
---@return number
function ObjectValueAddFloat(key, value) end

---@param key string
---@param value number
---@return number
function ObjectValueAddInteger(key, value) end

---@param key string
---@return number
---@return number
function ObjectValueAddObject(key) end

---@param key string
---@param value string
---@return number
function ObjectValueAddString(key, value) end

---@param key string
---@param valueX number
---@param valueY number
---@param valueZ number
---@return number
function ObjectValueAddVector3(key, valueX, valueY, valueZ) end

---@param key string
---@return number
---@return number
function ObjectValueGetArray(key) end

---@param key string
---@return boolean
---@return number
function ObjectValueGetBoolean(key) end

---@param key string
---@return number
---@return number
function ObjectValueGetFloat(key) end

---@param key string
---@return number
---@return number
function ObjectValueGetInteger(key) end

---@param key string
---@return number
---@return number
function ObjectValueGetObject(key) end

---@param key string
---@return string
---@return number
function ObjectValueGetString(key) end

---@param key string
---@return number
---@return number
function ObjectValueGetType(key) end

---@param key string
---@return vector3
---@return number
function ObjectValueGetVector3(key) end

function OnEnterMp() end

function OnEnterSp() end

---@param enable boolean
function OnesyncEnableRemoteAttachmentSanitization(enable) end

---@param vehicle Vehicle
function OpenBombBayDoors(vehicle) end

---@param p0 string
---@param p1 string
function OpenCommerceStore(p0, p1) end

function OpenOnlinePoliciesMenu() end

---@param patrolRoute string
function OpenPatrolRoute(patrolRoute) end

function OpenReportugcMenu() end

---@param taskSequenceId number
function OpenSequenceTask(taskSequenceId) end

function OpenSocialClubMenu() end

---@param vehicle Vehicle
function OpenVehicleBombBay(vehicle) end

---@param p0 number
---@param p1 number
---@param vehicleHash string|Hash
function OrderedBossVehicle(p0, p1, vehicleHash) end

---@param cam Cam
---@param p1 number
---@param p2 number
---@param p3 number
function OverrideCamSplineMotionBlur(cam, p1, p2, p3) end

---@param cam Cam
---@param p1 number
---@param p2 number
---@param p3 number
function OverrideCamSplineVelocity(cam, p1, p2, p3) end

---@param decalType number
---@param textureDict string
---@param textureName string
function OverrideDecalTexture(decalType, textureDict, textureName) end

function OverrideInteriorSmokeEnd() end

---@param level number
function OverrideInteriorSmokeLevel(level) end

---@param name string
function OverrideInteriorSmokeName(name) end

---@param scaling number
function OverrideLodscaleThisFrame(scaling) end

---@param hash string|Hash
---@param toggle boolean
function OverrideMicrophoneSettings(hash, toggle) end

---@param p0 number
---@param hudColor number
function OverrideMultiplayerChatColour(p0, hudColor) end

---@param gxtEntryHash string|Hash
function OverrideMultiplayerChatPrefix(gxtEntryHash) end

---@param ped Ped
---@param txd string
---@param txn string
---@return boolean
function OverridePedBadgeTexture(ped, txd, txn) end

---@param flag boolean
function OverridePedsCanStandOnTopFlag(flag) end

---@param flag boolean
function OverridePedsUseDefaultDriveByClipset(flag) end

---@param overriddenMaterialHash string|Hash
---@param scriptOverrides boolean
function OverridePlayerGroundMaterial(overriddenMaterialHash, scriptOverrides) end

---@param path string
function OverridePopGroups(path) end

---@param scheduleId number
---@param vehicleHash string|Hash
function OverridePopscheduleVehicleModel(scheduleId, vehicleHash) end

---@param state boolean
---@param reaction number
function OverrideReactionToVehicleSiren(state, reaction) end

---@param p0 boolean
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 boolean
---@return boolean
---@return vector3
---@return number
function OverrideSaveHouse(p0, p1, p2, p3, p4, p5) end

---@param voiceEffect string
function OverrideTrevorRage(voiceEffect) end

---@param streamName string
---@param override boolean
function OverrideUnderwaterStream(streamName, override) end

---@param vehicle Vehicle
---@param override boolean
---@param hornHash number
function OverrideVehHorn(vehicle, override, hornHash) end

---@param vehicle Vehicle
---@param can boolean
function OverrideVehiclePedsCanStandOnTopFlag(vehicle, can) end

---@return number
function ParticipantId() end

---@return number
function ParticipantIdToInt() end

---@param scaleformHandle number
---@return boolean
function PassKeyboardInputToScaleform(scaleformHandle) end

---@param decalType number
---@param textureDict string
---@param textureName string
function PatchDecalDiffuseMap(decalType, textureDict, textureName) end

---@param toggle boolean
function PauseClock(toggle) end

---@param toggle boolean
function PauseDeathArrestRestart(toggle) end

---@param hash string|Hash
function PauseMenuActivateContext(hash) end

---@param contextHash string|Hash
function PauseMenuDeactivateContext(contextHash) end

---@param toggle boolean
function PauseMenuDisableBusyspinner(toggle) end

---@return number
function PauseMenuGetIndexOfMouseHoveredSlot() end

---@return number
function PauseMenuGetMouseHoverIndex() end

---@return number
function PauseMenuGetMouseHoverUniqueId() end

---@return number
function PauseMenuGetUniqueIdOfMouseHoveredSlot() end

---@param contextHash string|Hash
---@return boolean
function PauseMenuIsContextActive(contextHash) end

---@return number
function PauseMenuIsContextMenuActive() end

---@param p0 number
function PauseMenuRedrawInstructionalButtons(p0) end

---@param bVisible boolean
---@param iColumnID number
---@param iSpinnerIndex number
function PauseMenuSetBusySpinner(bVisible, iColumnID, iSpinnerIndex) end

---@param setWarn boolean
function PauseMenuSetWarnOnTabChange(setWarn) end

---@param pageId number
function PauseMenuceptionGoDeeper(pageId) end

function PauseMenuceptionTheKick() end

---@param vehicle Vehicle
function PausePlaybackRecordedVehicle(vehicle) end

---@param finishCurrentLine boolean
function PauseScriptedConversation(finishCurrentLine) end

---@param enabled boolean
function PauseToggleFullscreenMap(enabled) end

function PausedScreenblurLoaded() end

---@param ped Ped
---@return boolean
function PedHasUseScenarioTask(ped) end

---@param ped Ped
---@return boolean
function PedSkipNextReloading(ped) end

---@param ped Ped
---@return number
function PedToNet(ped) end

---@param requestData string
---@param requestDataLength number
---@return number
function PerformHttpRequestInternal(requestData, requestDataLength) end

---@param requestData any
---@return number
function PerformHttpRequestInternalEx(requestData) end

---@param interior number
function PinInteriorInMemory(interior) end

---@param ropeId number
---@param vertex number
---@param x number
---@param y number
---@param z number
function PinRopeVertex(ropeId, vertex, x, y, z) end

---@param object Object
---@return boolean
function PlaceObjectOnGroundOrObjectProperly(object) end

---@param object Object
---@return boolean
function PlaceObjectOnGroundProperly(object) end

---@param object Object
---@return boolean
function PlaceObjectOnGroundProperly_2(object) end

---@param ped Ped
---@param speechName string
---@param speechParam string
function PlayAmbientSpeech1(ped, speechName, speechParam) end

---@param ped Ped
---@param speechName string
---@param speechParam string
function PlayAmbientSpeech2(ped, speechName, speechParam) end

---@param speechName string
---@param voiceName string
---@param x number
---@param y number
---@param z number
---@param speechParam string
function PlayAmbientSpeechAtCoords(speechName, voiceName, x, y, z, speechParam) end

---@param speechName string
---@param voiceName string
---@param x number
---@param y number
---@param z number
---@param speechParam string
function PlayAmbientSpeechFromPositionNative(speechName, voiceName, x, y, z, speechParam) end

---@param ped Ped
---@param speechName string
---@param voiceName string
---@param speechParam string
---@param p4 boolean
function PlayAmbientSpeechWithVoice(ped, speechName, voiceName, speechParam, p4) end

---@param ped Ped
---@param animDict string
---@param animName string
function PlayAnimOnRunningScenario(ped, animDict, animName) end

---@param pedHandle number
---@param animalType number
---@param speechName string
function PlayAnimalVocalization(pedHandle, animalType, speechName) end

---@param binkMovie number
function PlayBinkMovie(binkMovie) end

---@param cam Cam
---@param animName string
---@param animDictionary string
---@param x number
---@param y number
---@param z number
---@param xRot number
---@param yRot number
---@param zRot number
---@param p9 boolean
---@param p10 number
---@return boolean
function PlayCamAnim(cam, animName, animDictionary, x, y, z, xRot, yRot, zRot, p9, p10) end

---@param soundName string
---@param soundsetName string
function PlayDeferredSoundFrontend(soundName, soundsetName) end

---@param bActive boolean
function PlayEndCreditsMusic(bActive) end

---@param entity Entity
---@param animName string
---@param animDict string
---@param fBlendDelta number
---@param bLoop boolean
---@param bHoldLastFrame boolean
---@param bDriveToPose boolean
---@param fStartPhase number
---@param iFlags number
---@return boolean
function PlayEntityAnim(entity, animName, animDict, fBlendDelta, bLoop, bHoldLastFrame, bDriveToPose, fStartPhase, iFlags) end

---@param p0 number
---@param p4 number
---@param p5 number
---@return number
---@return number
---@return number
function PlayEntityScriptedAnim(p0, p4, p5) end

---@param ped Ped
---@param animName string
---@param animDict string
function PlayFacialAnim(ped, animName, animDict) end

---@param audioName string
function PlayMissionCompleteAudio(audioName) end

---@param ped Ped
---@param damageReason number
---@param rawDamage number
function PlayPain(ped, damageReason, rawDamage) end

---@param ped Ped
---@param speechName string
---@param speechParam string
function PlayPedAmbientSpeechAndCloneNative(ped, speechName, speechParam) end

---@param ped Ped
---@param speechName string
---@param speechParam string
function PlayPedAmbientSpeechNative(ped, speechName, speechParam) end

---@param ped Ped
---@param speechName string
---@param voiceName string
---@param speechParam string
---@param p4 boolean
function PlayPedAmbientSpeechWithVoiceNative(ped, speechName, voiceName, speechParam, p4) end

---@param ringtoneName string
---@param ped Ped
---@param p2 boolean
function PlayPedRingtone(ringtoneName, ped, p2) end

---@param name string
---@param p1 number
---@return number
function PlayPoliceReport(name, p1) end

---@param soundId number
---@param audioName string
---@param audioRef string
---@param p3 boolean
---@param p4 number
---@param p5 boolean
function PlaySound(soundId, audioName, audioRef, p3, p4, p5) end

---@param soundId number
---@param audioName string
---@param x number
---@param y number
---@param z number
---@param audioRef string
---@param isNetwork boolean
---@param range number
---@param p8 boolean
function PlaySoundFromCoord(soundId, audioName, x, y, z, audioRef, isNetwork, range, p8) end

---@param soundId number
---@param audioName string
---@param entity Entity
---@param audioRef string
---@param isNetwork boolean
---@param p5 number
function PlaySoundFromEntity(soundId, audioName, entity, audioRef, isNetwork, p5) end

---@param soundId number
---@param audioName string
---@param audioRef string
---@param p3 boolean
function PlaySoundFrontend(soundId, audioName, audioRef, p3) end
