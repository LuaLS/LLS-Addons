---@meta

---@param object Object
function PlayStreamFromObject(object) end

---@param ped Ped
function PlayStreamFromPed(ped) end

---@param x number
---@param y number
---@param z number
function PlayStreamFromPosition(x, y, z) end

---@param vehicle Vehicle
function PlayStreamFromVehicle(vehicle) end

function PlayStreamFrontend() end

---@param sceneId number
---@return boolean
function PlaySynchronizedAudioEvent(sceneId) end

---@param camera number
---@param scene number
---@param animName string
---@param animDictionary string
---@return boolean
function PlaySynchronizedCamAnim(camera, scene, animName, animDictionary) end

---@param entity Entity
---@param syncedScene number
---@param animName string
---@param animDictName string
---@param fBlendInDelta number
---@param fBlendOutDelta number
---@param iFlags number
---@param fMoverBlendInDelta number
---@return boolean
function PlaySynchronizedEntityAnim(entity, syncedScene, animName, animDictName, fBlendInDelta, fBlendOutDelta, iFlags, fMoverBlendInDelta) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param objectModelHash string|Hash
---@param sceneId number
---@param pAnimName string
---@param pAnimDictName string
---@param fBlendDelta number
---@param fBlendOutDelta number
---@param flags number
---@param fMoverBlendInDelta number
---@return boolean
function PlaySynchronizedMapEntityAnim(x, y, z, radius, objectModelHash, sceneId, pAnimName, pAnimDictName, fBlendDelta, fBlendOutDelta, flags, fMoverBlendInDelta) end

---@param ped Ped
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 boolean
function PlayTennisDiveAnim(ped, p1, p2, p3, p4, p5) end

---@param ped Ped
---@param animDict string
---@param animName string
---@param p3 number
---@param p4 number
---@param p5 boolean
function PlayTennisSwingAnim(ped, animDict, animName, p3, p4, p5) end

---@param vehicle Vehicle
---@param doorIndex number
function PlayVehicleDoorCloseSound(vehicle, doorIndex) end

---@param vehicle Vehicle
---@param doorIndex number
function PlayVehicleDoorOpenSound(vehicle, doorIndex) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
function PlayerAttachVirtualBound(p0, p1, p2, p3, p4, p5, p6, p7) end

function PlayerDetachVirtualBound() end

---@param p0 number
function PlaystatsAcquiredHiddenPackage(p0) end

---@param p0 number
---@param p1 number
function PlaystatsActivityDone(p0, p1) end

---@param p0 number
---@param p1 number
---@param p2 number
function PlaystatsAmbientMissionCrateCreated(p0, p1, p2) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
function PlaystatsArcadegame(p0, p1, p2, p3, p4, p5) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
function PlaystatsArenaWarSpectator(p0, p1, p2, p3, p4) end

---@param data number
function PlaystatsArenaWarsEnded(data) end

---@param id number
function PlaystatsAwardBadsport(id) end

---@param amount number
---@param _type string|Hash
---@param category string|Hash
function PlaystatsAwardXp(amount, _type, category) end

---@param action string
---@param value number
function PlaystatsBackgroundScriptAction(action, value) end

---@param p0 number
function PlaystatsBanAlert(p0) end

---@param data number
function PlaystatsBuyContraband(data) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function PlaystatsCarclubChallenge(p0, p1, p2, p3) end

---@param p0 number
function PlaystatsCarclubPoints(p0) end

---@param p0 number
---@param p1 number
function PlaystatsCarclubPrize(p0, p1) end

---@param p0 number
function PlaystatsCasinoBlackjack(p0) end

---@param p0 number
function PlaystatsCasinoBlackjackLight(p0) end

---@param p0 number
function PlaystatsCasinoChip(p0) end

---@param p0 number
function PlaystatsCasinoInsidetrack(p0) end

---@param p0 number
function PlaystatsCasinoInsidetrackLight(p0) end

---@param p0 number
function PlaystatsCasinoLuckyseven(p0) end

---@param data number
function PlaystatsCasinoMissionEnded(data) end

---@param p0 number
function PlaystatsCasinoRoulette(p0) end

---@param p0 number
function PlaystatsCasinoRouletteLight(p0) end

---@param p0 number
function PlaystatsCasinoSlotmachine(p0) end

---@param p0 number
function PlaystatsCasinoSlotmachineLight(p0) end

---@param p0 number
---@param p1 number
function PlaystatsCasinoStoryMissionEnded(p0, p1) end

---@param p0 number
function PlaystatsCasinoThreecardpoker(p0) end

---@param p0 number
function PlaystatsCasinoThreecardpokerLight(p0) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
function PlaystatsChangeMcEmblem(p0, p1, p2, p3, p4) end

---@param cheat string
function PlaystatsCheatApplied(cheat) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
function PlaystatsClothChange(p0, p1, p2, p3, p4) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 number
function PlaystatsCollectible(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
function PlaystatsCopyRankIntoNewSlot(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 number
---@param p1 number
---@param p2 number
function PlaystatsCrateCreated(p0, p1, p2) end

---@param p0 number
---@param p1 number
---@param p2 number
function PlaystatsCrateCreatedMissionDone(p0, p1, p2) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
function PlaystatsCrateDrop(p0, p1, p2, p3, p4, p5) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
function PlaystatsCrateDropMissionDone(p0, p1, p2, p3, p4, p5) end

---@param data number
function PlaystatsDarMissionEnd(data) end

---@param data number
function PlaystatsDefendContraband(data) end

---@param p0 number
function PlaystatsDirectorMode(p0) end

---@param p0 number
---@param p1 number
---@param p2 number
function PlaystatsDroneUsage(p0, p1, p2) end

---@param data number
function PlaystatsDupeDetection(data) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
function PlaystatsEarnedMcPoints(p0, p1, p2, p3, p4, p5) end

---@param data number
function PlaystatsEnterSessionPack(data) end

---@param p0 number
function PlaystatsExtraEvent(p0) end

---@param p0 number
---@param p1 number
function PlaystatsFriendActivity(p0, p1) end

---@param data number
function PlaystatsGunrunMissionEnded(data) end

---@param data number
function PlaystatsH2FmprepEnd(data) end

---@param p1 number
---@param p2 number
---@param p3 number
---@return number
function PlaystatsH2InstanceEnd(p1, p2, p3) end

---@param hash string|Hash
---@param p1 number
function PlaystatsHeistSaveCheat(hash, p1) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function PlaystatsHoldUp(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function PlaystatsHoldUpMissionDone(p0, p1, p2, p3) end

---@param time number
function PlaystatsIdleKick(time) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function PlaystatsImpExp(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function PlaystatsImportExportMissionDone(p0, p1, p2, p3) end

---@param p0 number
function PlaystatsInventory(p0) end

---@return number
---@return number
---@return number
---@return number
function PlaystatsJobBend() end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
function PlaystatsLeaveJobChain(p0, p1, p2, p3, p4) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
function PlaystatsMatchStarted(p0, p1, p2, p3, p4, p5, p6) end

---@param p1 number
---@param p2 number
---@param p3 number
---@return number
function PlaystatsMissionCheckpoint(p1, p2, p3) end

---@param p1 number
---@param p2 number
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
---@return number
function PlaystatsMissionOver(p1, p2, p3, p4, p5) end

---@param p1 number
---@param p2 number
---@param p3 boolean
---@return number
function PlaystatsMissionStarted(p1, p2, p3) end

---@param p0 number
function PlaystatsNpcInvite(p0) end

---@param p0 number
---@param p1 number
---@param p2 number
function PlaystatsOddjobDone(p0, p1, p2) end

---@param p0 boolean
---@param p1 number
---@param p2 number
---@param p3 number
function PlaystatsPassiveMode(p0, p1, p2, p3) end

---@param modelHash string|Hash
function PlaystatsPegasaircraft(modelHash) end

---@param data number
function PlaystatsPiMenuHideSettings(data) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function PlaystatsPropChange(p0, p1, p2, p3) end

---@param element number
---@param item string
function PlaystatsQuickfixTool(element, item) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
function PlaystatsRaceCheckpoint(p0, p1, p2, p3, p4) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 number
function PlaystatsRaceToPoint(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 number
function PlaystatsRaceToPointMissionDone(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9) end

---@param name string
---@param p1 number
---@param p2 number
---@param p3 number
function PlaystatsRandomMissionDone(name, p1, p2, p3) end

---@param rank number
function PlaystatsRankUp(rank) end

---@param data number
function PlaystatsRecoverContraband(data) end

---@param p0 number
function PlaystatsRobberyFinale(p0) end

---@param p0 number
function PlaystatsRobberyPrep(p0) end

---@param amount number
---@param act number
---@param player Player
---@param cm number
function PlaystatsRosBet(amount, act, player, cm) end

---@param data number
function PlaystatsSellContraband(data) end

---@param joinType number
function PlaystatsSetJoinType(joinType) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
function PlaystatsShopItem(p0, p1, p2, p3, p4) end

---@param data number
function PlaystatsSmugMissionEnded(data) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function PlaystatsSpectatorWheelSpin(p0, p1, p2, p3) end

---@param amount number
function PlaystatsSpentPiCustomLoadout(amount) end

function PlaystatsStartOfflineMode() end

function PlaystatsStartTrackingStunts() end

---@param data number
function PlaystatsStoneHatchetEnd(data) end

function PlaystatsStopTrackingStunts() end

function PlaystatsStuntPerformedEventAllowTrigger() end

function PlaystatsStuntPerformedEventDisallowTrigger() end

---@param weaponHash string|Hash
---@param componentHashTo string|Hash
---@param componentHashFrom string|Hash
function PlaystatsWeaponModeChange(weaponHash, componentHashTo, componentHashFrom) end

---@param scaleformHash string|Hash
---@param p1 number
function PlaystatsWebsiteVisited(scaleformHash, p1) end

---@param cam Cam
---@param x number
---@param y number
---@param z number
function PointCamAtCoord(cam, x, y, z) end

---@param cam Cam
---@param entity Entity
---@param offsetX number
---@param offsetY number
---@param offsetZ number
---@param p5 boolean
function PointCamAtEntity(cam, entity, offsetX, offsetY, offsetZ, p5) end

---@param cam Cam
---@param ped Ped
---@param boneIndex number
---@param x number
---@param y number
---@param z number
---@param p6 boolean
function PointCamAtPedBone(cam, ped, boneIndex, x, y, z, p6) end

---@param vehicle Vehicle
function PopOutVehicleWindscreen(vehicle) end

---@return number
function PopScaleformMovieFunction() end

function PopScaleformMovieFunctionVoid() end

function PopTimecycleModifier() end

function PopulateNow() end

---@param base number
---@param exponent number
---@return number
function Pow(base, exponent) end

---@param srl string
function PrefetchSrl(srl) end

function PreloadBusyspinner() end

---@param name string
function PreloadCloudHat(name) end

---@param displaySubtitles boolean
---@param addToBriefScreen boolean
---@param cloneConversation boolean
---@param interruptible boolean
function PreloadScriptConversation(displaySubtitles, addToBriefScreen, cloneConversation, interruptible) end

---@param displaySubtitles boolean
---@param addToBriefScreen boolean
function PreloadScriptPhoneConversation(displaySubtitles, addToBriefScreen) end

---@param model string|Hash
function PreloadVehicleAudio(model) end

---@param model string|Hash
function PreloadVehicleAudioBank(model) end

---@param p0 number
---@param modType number
---@param p2 number
function PreloadVehicleMod(p0, modType, p2) end

---@param alarmName string
---@return boolean
function PrepareAlarm(alarmName) end

---@param lightType number
---@param flags number
---@param x number
---@param y number
---@param z number
---@param r number
---@param g number
---@param b number
---@param intensity number
function PrepareLight(lightType, flags, x, y, z, r, g, b, intensity) end

---@param eventName string
---@return boolean
function PrepareMusicEvent(eventName) end

---@param audioEvent string
---@param startOffsetMs number
---@return boolean
function PrepareSynchronizedAudioEvent(audioEvent, startOffsetMs) end
