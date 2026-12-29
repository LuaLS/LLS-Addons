---@meta

---@param size number
---@param structName string
---@return number
function StartSaveStruct(size, structName) end

---@param size number
---@param structName string
---@return number
function StartSaveStructWithSize(size, structName) end

---@param effectName string
---@param duration number
---@param looped boolean
function StartScreenEffect(effectName, duration, looped) end

---@param displaySubtitles boolean
---@param addToBriefScreen boolean
---@param cloneConversation boolean
---@param interruptible boolean
function StartScriptConversation(displaySubtitles, addToBriefScreen, cloneConversation, interruptible) end

---@param X number
---@param Y number
---@param Z number
---@param maxChildren number
---@param isGasFire boolean
---@return number
function StartScriptFire(X, Y, Z, maxChildren, isGasFire) end

---@param displaySubtitles boolean
---@param addToBriefScreen boolean
function StartScriptPhoneConversation(displaySubtitles, addToBriefScreen) end

---@param entity Entity
---@param flags1 number
---@param flags2 number
---@return number
function StartShapeTestBound(entity, flags1, flags2) end

---@param entity Entity
---@param flags1 number
---@param flags2 number
---@return number
function StartShapeTestBoundingBox(entity, flags1, flags2) end

---@param x number
---@param y number
---@param z number
---@param x1 number
---@param y1 number
---@param z1 number
---@param rotX number
---@param rotY number
---@param rotZ number
---@param p9 number
---@param flags number
---@param entity Entity
---@param p12 number
---@return number
function StartShapeTestBox(x, y, z, x1, y1, z1, rotX, rotY, rotZ, p9, flags, entity, p12) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param radius number
---@param flags number
---@param entity Entity
---@param p9 number
---@return number
function StartShapeTestCapsule(x1, y1, z1, x2, y2, z2, radius, flags, entity, p9) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param radius number
---@param flags number
---@param entity Entity
---@param p9 number
---@return number
function StartShapeTestCapsule_2(x1, y1, z1, x2, y2, z2, radius, flags, entity, p9) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param traceFlags number
---@param entity Entity
---@param optionFlags number
---@return number
function StartShapeTestLosProbe(x1, y1, z1, x2, y2, z2, traceFlags, entity, optionFlags) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param flags number
---@param entity Entity
---@param p8 number
---@return number
function StartShapeTestRay(x1, y1, z1, x2, y2, z2, flags, entity, p8) end

---@param flag number
---@param entity Entity
---@param flag2 number
---@return number
---@return vector3
---@return vector3
function StartShapeTestSurroundingCoords(flag, entity, flag2) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param radius number
---@param flags number
---@param entity Entity
---@param p9 number
---@return number
function StartShapeTestSweptSphere(x1, y1, z1, x2, y2, z2, radius, flags, entity, p9) end

---@param vehicle Vehicle
function StartVehicleAlarm(vehicle) end

---@param vehicle Vehicle
---@param duration number
---@param mode string|Hash
---@param forever boolean
function StartVehicleHorn(vehicle, duration, mode, forever) end

---@param statSlot number
---@return number
function StatClearSlotForReload(statSlot) end

---@param p0 number
---@return number
function StatDeleteSlot(p0) end

---@param statHash string|Hash
---@param p2 number
---@return boolean
---@return boolean
function StatGetBool(statHash, p2) end

---@param statName string|Hash
---@param mask number
---@param p2 number
---@return boolean
function StatGetBoolMasked(statName, mask, p2) end

---@return number
function StatGetCancelSaveMigrationStatus() end

---@param statHash string|Hash
---@param p2 number
---@param p3 number
---@return boolean
---@return number
function StatGetDate(statHash, p2, p3) end

---@param statHash string|Hash
---@param p2 number
---@return boolean
---@return number
function StatGetFloat(statHash, p2) end

---@param statHash string|Hash
---@param p2 number
---@return boolean
---@return number
function StatGetInt(statHash, p2) end

---@param statName string|Hash
---@return string
function StatGetLicensePlate(statName) end

---@param p0 number
---@param p2 number
---@param p3 number
---@param p4 number
---@return boolean
---@return number
function StatGetMaskedInt(p0, p2, p3, p4) end

---@param statName string|Hash
---@return number
function StatGetNumberOfDays(statName) end

---@param statName string|Hash
---@return number
function StatGetNumberOfHours(statName) end

---@param statName string|Hash
---@return number
function StatGetNumberOfMinutes(statName) end

---@param statName string|Hash
---@return number
function StatGetNumberOfSeconds(statName) end

---@param p0 number
---@return number
function StatGetPackedBoolMask(p0) end

---@param p0 number
---@return number
function StatGetPackedIntMask(p0) end

---@param p0 number
---@param p4 number
---@return boolean
---@return number
---@return number
---@return number
function StatGetPos(p0, p4) end

---@param p0 number
---@return number
---@return number
function StatGetSaveMigrationConsumeContentUnlockStatus(p0) end

---@param data number
---@return number
---@return number
function StatGetSaveMigrationStatus(data) end

---@param statHash string|Hash
---@param p1 number
---@return string
function StatGetString(statHash, p1) end

---@param p0 number
---@return string
function StatGetUserId(p0) end

---@param statName string|Hash
---@param value number
function StatIncrement(statName, value) end

---@param p0 number
---@return boolean
function StatLoad(p0) end

---@param p0 number
---@return boolean
function StatLoadPending(p0) end

---@param platformName string
---@return boolean
function StatMigrateSave(platformName) end

---@param p0 number
---@param p1 boolean
---@param p2 number
---@return boolean
function StatSave(p0, p1, p2) end

---@return boolean
function StatSaveMigrationCancel() end

---@param contentId string|Hash
---@param srcPlatform string
---@param srcGamerHandle string
---@return boolean
function StatSaveMigrationConsumeContentUnlock(contentId, srcPlatform, srcGamerHandle) end

---@return boolean
function StatSaveMigrationStatusStart() end

---@return boolean
function StatSavePending() end

---@return boolean
function StatSavePendingOrRequested() end

---@param toggle boolean
function StatSetBlockSaves(toggle) end

---@param statName string|Hash
---@param value boolean
---@param save boolean
---@return boolean
function StatSetBool(statName, value, save) end

---@param statName string|Hash
---@param value boolean
---@param mask number
---@param save boolean
---@return boolean
function StatSetBoolMasked(statName, value, mask, save) end

function StatSetCheatIsActive() end

---@param statName string|Hash
---@param p1 boolean
---@return boolean
function StatSetCurrentPosixTime(statName, p1) end

---@param statName string|Hash
---@param numFields number
---@param save boolean
---@return boolean
---@return number
function StatSetDate(statName, numFields, save) end

---@param statName string|Hash
---@param value number
---@param save boolean
---@return boolean
function StatSetFloat(statName, value, save) end

---@param statName string|Hash
---@param value string
---@param save boolean
---@return boolean
function StatSetGxtLabel(statName, value, save) end

---@param statName string|Hash
---@param value number
---@param save boolean
---@return boolean
function StatSetInt(statName, value, save) end

---@param statName string|Hash
---@param str string
---@return boolean
function StatSetLicensePlate(statName, str) end

---@param statName string|Hash
---@param p1 number
---@param p2 number
---@param p3 number
---@param save boolean
---@return boolean
function StatSetMaskedInt(statName, p1, p2, p3, save) end

---@param statName string|Hash
---@param x number
---@param y number
---@param z number
---@param save boolean
---@return boolean
function StatSetPos(statName, x, y, z, save) end

---@param profileSetting number
---@param value number
function StatSetProfileSetting(profileSetting, value) end

---@param profileSetting number
---@param value number
function StatSetProfileSettingValue(profileSetting, value) end

---@param statName string|Hash
---@param value string
---@param save boolean
---@return boolean
function StatSetString(statName, value, save) end

---@param statName string|Hash
---@param value string
---@param save boolean
---@return boolean
function StatSetUserId(statName, value, save) end

---@param p0 number
---@return boolean
function StatSlotIsLoaded(p0) end

---@param bagName string
---@param key string
---@return boolean
function StateBagHasKey(bagName, key) end

---@param vehicle Vehicle
---@param toggle boolean
function SteerUnlockBias(vehicle, toggle) end

---@param alarmName string
---@param instantStop boolean
function StopAlarm(alarmName, instantStop) end

---@param instantStop boolean
function StopAllAlarms(instantStop) end

function StopAllGarageActivity() end

function StopAllScreenEffects() end

---@param ped Ped
---@param p1 number
---@param p2 boolean
function StopAnimPlayback(ped, p1, p2) end

---@param ped Ped
---@param animDictionary string
---@param animationName string
---@param animExitSpeed number
function StopAnimTask(ped, animDictionary, animationName, animExitSpeed) end

function StopAnyPedModelBeingSuppressed() end

---@param sceneName string
function StopAudioScene(sceneName) end

function StopAudioScenes() end

function StopBenchmarkRecording() end

---@param binkMovie number
function StopBinkMovie(binkMovie) end

---@param vehicle Vehicle
function StopBringVehicleToHalt(vehicle) end

---@param cam Cam
function StopCamPointing(cam) end

---@param cam Cam
---@param p1 boolean
function StopCamShaking(cam, p1) end

---@param p0 boolean
function StopCinematicCamShaking(p0) end

---@param p0 string|Hash
function StopCinematicShot(p0) end

---@param ped Ped
function StopCurrentPlayingAmbientSpeech(ped) end

---@param ped Ped
function StopCurrentPlayingSpeech(ped) end

---@param p0 boolean
function StopCutscene(p0) end

function StopCutsceneAudio() end

function StopCutsceneCamShaking() end

function StopCutsceneImmediately() end

---@param entity Entity
---@param animation string
---@param animGroup string
---@param p3 number
---@return number
function StopEntityAnim(entity, animation, animGroup, p3) end

---@param entity Entity
function StopEntityFire(entity) end

---@param x number
---@param y number
---@param z number
---@param radius number
function StopFireInRange(x, y, z, radius) end

---@param bStopImmediately boolean
function StopGameplayCamShaking(bStopImmediately) end

---@param bStopImmediately boolean
function StopGameplayHint(bStopImmediately) end

---@param padIndex number
function StopPadShake(padIndex) end

---@param ptfxHandle number
---@param p1 boolean
function StopParticleFxLooped(ptfxHandle, p1) end

---@param ped Ped
function StopPedRingtone(ped) end

---@param ped Ped
---@param shouldDisable boolean
function StopPedSpeaking(ped, shouldDisable) end

---@param ped Ped
---@param shouldDisable boolean
function StopPedSpeakingSynced(ped, shouldDisable) end

---@param ped Ped
function StopPedWeaponFiringWhenDropped(ped) end

---@param vehicle Vehicle
function StopPlaybackRecordedVehicle(vehicle) end

function StopPlayerSwitch() end

function StopPlayerTeleport() end

function StopRecording() end

function StopRecordingAndDiscardClip() end

function StopRecordingAndSaveClip() end

function StopRecordingThisFrame() end

---@param bShouldApplyAcrossAllThreads boolean
---@param distanceToBlend number
---@param blendType number
function StopRenderingScriptCamsUsingCatchUp(bShouldApplyAcrossAllThreads, distanceToBlend, blendType) end

---@param resourceName string
---@return boolean
function StopResource(resourceName) end

---@param ropeId number
function StopRopeUnwindingFront(ropeId) end

---@param ropeId number
function StopRopeWinding(ropeId) end

function StopSaveArray() end

function StopSaveData() end

function StopSaveStruct() end

---@param effectName string
function StopScreenEffect(effectName) end

---@param bStopImmediately boolean
function StopScriptGlobalShaking(bStopImmediately) end

---@param finishCurrentLine boolean
---@return number
function StopScriptedConversation(finishCurrentLine) end

function StopSmokeGrenadeExplosionSounds() end

---@param soundId number
function StopSound(soundId) end

function StopStream() end

---@param p0 number
---@return boolean
function StopSynchronizedAudioEvent(p0) end

---@param entity Entity
---@param p1 number
---@param p2 boolean
---@return boolean
function StopSynchronizedEntityAnim(entity, p1, p2) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@return boolean
function StopSynchronizedMapEntityAnim(p0, p1, p2, p3, p4, p5) end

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
function StreamvolCreateFrustum(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@return number
function StreamvolCreateLine(p0, p1, p2, p3, p4, p5, p6) end

---@param x number
---@param y number
---@param z number
---@param rad number
---@param p4 number
---@param p5 number
---@return number
function StreamvolCreateSphere(x, y, z, rad, p4, p5) end

---@param unused number
function StreamvolDelete(unused) end

---@param unused number
---@return boolean
function StreamvolHasLoaded(unused) end
