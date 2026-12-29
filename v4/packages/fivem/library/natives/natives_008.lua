---@meta

function EnableCrosshairThisFrame() end

---@param p0 number
function EnableDeathbloodSeethrough(p0) end

---@param dispatchService number
---@param toggle boolean
function EnableDispatchService(dispatchService, toggle) end

function EnableEditorRuntime() end

---@param enabled boolean
function EnableEnhancedHostSupport(enabled) end

---@param entity Entity
function EnableEntityUnk(entity) end

---@param mapObjectHash string|Hash
function EnableExteriorCullModelThisFrame(mapObjectHash) end

---@param toggle boolean
function EnableGameplayCam(toggle) end

---@param plane number
---@param propeller number
function EnableIndividualPlanePropeller(plane, propeller) end

---@param interior number
---@param entitySetName string
function EnableInteriorProp(interior, entitySetName) end

---@param toggle boolean
function EnableLaserSightRendering(toggle) end

---@param phase number
function EnableMoonCycleOverride(phase) end

---@param toggle boolean
function EnableMovieKeyframeWait(toggle) end

---@param toggle boolean
function EnableMovieSubtitles(toggle) end

---@param toggle number
function EnableMpDlcMaps(toggle) end

---@param garageHash string|Hash
---@param toggle boolean
function EnableSavingInGarage(garageHash, toggle) end

---@param brainSet number
function EnableScriptBrainSet(brainSet) end

---@param mapObjectHash string|Hash
function EnableScriptCullModelThisFrame(mapObjectHash) end

---@param player Player
---@param toggle boolean
function EnableSpecialAbility(player, toggle) end

---@param vehicle Vehicle
---@param enable boolean
function EnableStallWarningSounds(vehicle, enable) end

function EnableStuntJumpAudio() end

---@param p0 number
function EnableStuntJumpSet(p0) end

function EnableSwitchPauseBeforeDescent() end

---@param ped Ped
---@param toggle boolean
---@param p2 boolean
function EnableTennisMode(ped, toggle, p2) end

---@param vehicle Vehicle
---@param toggle boolean
function EnableVehicleExhaustPops(vehicle, toggle) end

---@param vehicle Vehicle
---@param enableFanbeltDamage boolean
function EnableVehicleFanbeltDamage(vehicle, enableFanbeltDamage) end

---@param handle number
function EndFindKvp(handle) end

---@param findHandle number
function EndFindObject(findHandle) end

---@param findHandle number
function EndFindPed(findHandle) end

---@param findHandle number
function EndFindPickup(findHandle) end

---@param findHandle number
function EndFindVehicle(findHandle) end

function EndPetrolTrailDecals() end

function EndReplayStats() end

function EndScaleformMovieMethod() end

---@return number
function EndScaleformMovieMethodReturn() end

---@return number
function EndScaleformMovieMethodReturnValue() end

function EndSrl() end

---@param busySpinnerType number
function EndTextCommandBusyString(busySpinnerType) end

---@param busySpinnerType number
function EndTextCommandBusyspinnerOn(busySpinnerType) end

function EndTextCommandClearPrint() end

---@param shape number
---@param loop boolean
---@param beep boolean
---@param duration number
function EndTextCommandDisplayHelp(shape, loop, beep, duration) end

---@param x number
---@param y number
function EndTextCommandDisplayText(x, y) end

---@param x number
---@param y number
---@return number
function EndTextCommandGetLineCount(x, y) end

---@param p0 boolean
---@return number
function EndTextCommandGetWidth(p0) end

---@return boolean
function EndTextCommandIsMessageDisplayed() end

---@param hudIndex number
---@return boolean
function EndTextCommandIsThisHelpMessageBeingDisplayed(hudIndex) end

---@param x number
---@param y number
---@return number
function EndTextCommandLineCount(x, y) end

---@param p0 boolean
function EndTextCommandObjective(p0) end

---@param buttonIndex number
function EndTextCommandOverrideButtonText(buttonIndex) end

---@param duration number
---@param drawImmediately boolean
function EndTextCommandPrint(duration, drawImmediately) end

function EndTextCommandScaleformString() end

function EndTextCommandScaleformString_2() end

---@param blip Blip
function EndTextCommandSetBlipName(blip) end

---@param textureDict string
---@param textureName string
---@param rpBonus number
---@param colorOverlay number
---@param titleLabel string
---@return number
function EndTextCommandThefeedPostAward(textureDict, textureName, rpBonus, colorOverlay, titleLabel) end

---@param chTitle string
---@param clanTxd string
---@param clanTxn string
---@param isImportant boolean
---@param showSubtitle boolean
---@return number
function EndTextCommandThefeedPostCrewRankup(chTitle, clanTxd, clanTxn, isImportant, showSubtitle) end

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
function EndTextCommandThefeedPostCrewtag(crewTypeIsPrivate, crewTagContainsRockstar, rank, hasFounderStatus, isImportant, clanHandle, r, g, b) end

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
function EndTextCommandThefeedPostCrewtagWithGameName(crewTypeIsPrivate, crewTagContainsRockstar, rank, isLeader, isImportant, clanHandle, gamerStr, r, g, b) end

---@param textureDict string
---@param textureName string
---@param flash boolean
---@param iconType number
---@param sender string
---@param subject string
---@return number
function EndTextCommandThefeedPostMessagetext(textureDict, textureName, flash, iconType, sender, subject) end

---@param txdName string
---@param textureName string
---@param flash boolean
---@param iconType number
---@param sender string
---@param subject string
---@return number
function EndTextCommandThefeedPostMessagetextEntry(txdName, textureName, flash, iconType, sender, subject) end

---@param txdName string
---@param textureName string
---@param flash boolean
---@param iconType number
---@param sender string
---@param subject string
---@return number
function EndTextCommandThefeedPostMessagetextGxtEntry(txdName, textureName, flash, iconType, sender, subject) end

---@param picTxd string
---@param picTxn string
---@param flash boolean
---@param iconType number
---@param nameStr string
---@param subtitleStr string
---@param durationMultiplier number
---@return number
function EndTextCommandThefeedPostMessagetextTu(picTxd, picTxn, flash, iconType, nameStr, subtitleStr, durationMultiplier) end

---@param picTxd string
---@param picTxn string
---@param flash boolean
---@param iconType number
---@param nameStr string
---@param subtitleStr string
---@param duration number
---@param crewPackedStr string
---@return number
function EndTextCommandThefeedPostMessagetextWithCrewTag(picTxd, picTxn, flash, iconType, nameStr, subtitleStr, duration, crewPackedStr) end

---@param picTxd string
---@param picTxn string
---@param flash boolean
---@param iconType1 number
---@param nameStr string
---@param subtitleStr string
---@param duration number
---@param crewPackedStr string
---@param iconType2 number
---@param textColor number
---@return number
function EndTextCommandThefeedPostMessagetextWithCrewTagAndAdditionalIcon(picTxd, picTxn, flash, iconType1, nameStr, subtitleStr, duration, crewPackedStr, iconType2, textColor) end

---@param isImportant boolean
---@param showInBrief boolean
---@return number
function EndTextCommandThefeedPostMpticker(isImportant, showInBrief) end

---@param eType number
---@param iIcon number
---@param sTitle string
---@return number
function EndTextCommandThefeedPostReplayIcon(eType, iIcon, sTitle) end

---@param _type number
---@param button string
---@param text string
---@return number
function EndTextCommandThefeedPostReplayInput(_type, button, text) end

---@param statTitle string
---@param iconEnum number
---@param stepVal boolean
---@param barValue number
---@param isImportant boolean
---@param picTxd string
---@param picTxn string
---@return number
function EndTextCommandThefeedPostStats(statTitle, iconEnum, stepVal, barValue, isImportant, picTxd, picTxn) end

---@param isImportant boolean
---@param showInBrief boolean
---@return number
function EndTextCommandThefeedPostTicker(isImportant, showInBrief) end

---@param isImportant boolean
---@param showInBrief boolean
---@return number
function EndTextCommandThefeedPostTickerForced(isImportant, showInBrief) end

---@param isImportant boolean
---@param showInBrief boolean
---@return number
function EndTextCommandThefeedPostTickerWithTokens(isImportant, showInBrief) end

---@param chTitle string
---@param iconType number
---@param chSubtitle string
---@return number
function EndTextCommandThefeedPostUnlock(chTitle, iconType, chSubtitle) end

---@param chTitle string
---@param iconType number
---@param chSubtitle string
---@param isImportant boolean
---@return number
function EndTextCommandThefeedPostUnlockTu(chTitle, iconType, chSubtitle, isImportant) end

---@param chTitle string
---@param iconType number
---@param chSubtitle string
---@param isImportant boolean
---@param titleColor number
---@param p5 boolean
---@return number
function EndTextCommandThefeedPostUnlockTuWithColor(chTitle, iconType, chSubtitle, isImportant, titleColor, p5) end

---@param ch1TXD string
---@param ch1TXN string
---@param val1 number
---@param ch2TXD string
---@param ch2TXN string
---@param val2 number
---@return number
function EndTextCommandThefeedPostVersusTu(ch1TXD, ch1TXN, val1, ch2TXD, ch2TXN, val2) end

---@param buttonIndex number
function EndTextCommandTimer(buttonIndex) end

function EndTextCommandUnparsedScaleformString() end

function EndTextComponent() end

---@param entity Entity
function EnsureEntityStateBag(entity) end

function EnterCursorMode() end

---@param entity Entity
function EntityDescriptionText(entity) end

---@param commandString string
function ExecuteCommand(commandString) end

---@param x number
---@param y number
---@param z number
function ExpandWorldLimits(x, y, z) end

---@param data string
---@param objectId number
---@param tree string
---@return number
function ExperimentalLoadCloneCreate(data, objectId, tree) end

---@param entity Entity
---@param data string
function ExperimentalLoadCloneSync(entity, data) end

---@param entity Entity
---@return string
function ExperimentalSaveCloneCreate(entity) end

---@param entity Entity
---@return string
function ExperimentalSaveCloneSync(entity) end

---@param ped Ped
---@param weaponHash string|Hash
function ExplodePedHead(ped, weaponHash) end

---@param ped Ped
---@param weaponHash string|Hash
---@param p2 boolean
function ExplodeProjectiles(ped, weaponHash, p2) end

---@param vehicle Vehicle
---@param isAudible boolean
---@param isInvisible boolean
function ExplodeVehicle(vehicle, isAudible, isInvisible) end

---@param vehicle Vehicle
---@param p1 boolean
function ExplodeVehicleInCutscene(vehicle, p1) end

---@param x number
---@param y number
---@param z number
function ExtendWorldBoundaryForPlayer(x, y, z) end

---@return boolean
function FacebookDoUnkCheck() end

---@return boolean
function FacebookIsAvailable() end

---@return boolean
function FacebookIsSendingData() end

---@return boolean
function FacebookSetCreateCharacterComplete() end

---@param heistName string
---@param cashEarned number
---@param xpEarned number
---@return boolean
function FacebookSetHeistComplete(heistName, cashEarned, xpEarned) end

---@param milestoneId number
---@return boolean
function FacebookSetMilestoneComplete(milestoneId) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param duration number
function FadeDecalsInRange(x, y, z, radius, duration) end

---@param p0 boolean
function FadeOutLocalPlayer(p0) end

---@param p0 number
function FadeUpPedLight(p0) end

---@param p1 number
---@param p2 number
---@return boolean
---@return number
function FilloutPmPlayerList(p1, p2) end

---@param p2 number
---@param p3 number
---@return boolean
---@return number
---@return number
function FilloutPmPlayerListWithNames(p2, p3) end

---@param ped Ped
function FinalizeHeadBlend(ped) end

---@param animDictionary string
---@param animName string
---@param p2 string
---@return boolean
---@return number
---@return number
function FindAnimEventPhase(animDictionary, animName, p2) end

---@param outEntity number
---@return number
---@return number
function FindFirstObject(outEntity) end

---@param outEntity number
---@return number
---@return number
function FindFirstPed(outEntity) end

---@param outEntity number
---@return number
---@return number
function FindFirstPickup(outEntity) end

---@param outEntity number
---@return number
---@return number
function FindFirstVehicle(outEntity) end

---@param handle number
---@return string
function FindKvp(handle) end

---@param findHandle number
---@param outEntity? number
---@return boolean
---@return number
function FindNextObject(findHandle, outEntity) end

---@param findHandle number
---@param outEntity? number
---@return boolean
---@return number
function FindNextPed(findHandle, outEntity) end

---@param findHandle number
---@param outEntity? number
---@return boolean
---@return number
function FindNextPickup(findHandle, outEntity) end

---@param findHandle number
---@param outEntity? number
---@return boolean
---@return number
function FindNextVehicle(findHandle, outEntity) end

---@param stationNameHash number
---@return number
function FindRadioStationIndex(stationNameHash) end

---@param ped Ped
---@return vector3
function FindRandomPointInSpace(ped) end

---@param posX number
---@param posY number
---@param posZ number
---@param dirX number
---@param dirY number
---@param dirZ number
---@param distance number
---@return boolean
---@return vector3
function FindSpawnPointInDirection(posX, posY, posZ, dirX, dirY, dirZ, distance) end

---@param entity Entity
---@return number
function FindVehicleCarryingThisEntity(entity) end

---@param zoneId number
---@param x number
---@param y number
---@param z number
function FireAirDefenseWeapon(zoneId, x, y, z) end

---@param object Object
function FixObjectFragment(object) end

---@param vehicle Vehicle
---@param windowIndex number
function FixVehicleWindow(vehicle, windowIndex) end

---@param toggle boolean
function FlagPlayerContextInTournament(toggle) end

---@param private_ boolean
function FlagServerAsPrivate(private_) end

---@param millisecondsToFlash number
function FlashAbilityBar(millisecondsToFlash) end

function FlashMinimapDisplay() end

---@param hudColorIndex number
function FlashMinimapDisplayWithColor(hudColorIndex) end

---@param p0 boolean
function FlashWantedDisplay(p0) end

---@param value number
---@return number
function Floor(value) end

function FlushResourceKvp() end
