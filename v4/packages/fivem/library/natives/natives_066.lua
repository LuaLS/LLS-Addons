---@meta

---@param name string
---@param toggle boolean
function SetMapdatacullboxEnabled(name, toggle) end

---@param maximumValue number
function SetMaxArmourHudDisplay(maximumValue) end

---@param maximumValue number
function SetMaxHealthHudDisplay(maximumValue) end

---@param modelHash string|Hash
---@param p1 number
function SetMaxNumPortablePickupsCarriedByPlayer(modelHash, p1) end

---@param maxWantedLevel number
function SetMaxWantedLevel(maxWantedLevel) end

---@param p0 boolean
---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param x3 number
---@param y3 number
---@param z3 number
function SetMicrophonePosition(p0, x1, y1, z1, x2, y2, z2, x3, y3, z3) end

---@param value number
function SetMillisecondsPerGameMinute(value) end

---@param toggle boolean
function SetMinigameInProgress(toggle) end

---@param altitude number
---@param p1 boolean
function SetMinimapAltitudeIndicatorLevel(altitude, p1) end

---@param altitude number
---@param p1 boolean
function SetMinimapAttitudeIndicatorLevel(altitude, p1) end

---@param toggle boolean
function SetMinimapBlockWaypoint(toggle) end

---@param _type number
function SetMinimapClipType(_type) end

---@param componentID number
---@param toggle boolean
---@param hudColor number
---@return number
function SetMinimapComponent(componentID, toggle, hudColor) end

---@param name string
---@param alignX string
---@param alignY string
---@param posX number
---@param posY number
---@param sizeX number
---@param sizeY number
function SetMinimapComponentPosition(name, alignX, alignY, posX, posY, sizeX, sizeY) end

---@param x number
---@param y number
---@param z number
function SetMinimapFowRevealCoordinate(x, y, z) end

---@param hole number
function SetMinimapGolfCourse(hole) end

function SetMinimapGolfCourseOff() end

---@param toggle boolean
function SetMinimapHideFow(toggle) end

---@param toggle boolean
function SetMinimapInPrologue(toggle) end

---@param toggle boolean
---@param ped Ped
function SetMinimapInSpectatorMode(toggle, ped) end

---@param miniMap number
---@param x number
---@param y number
---@param xScale number
---@param yScale number
---@param alpha number
function SetMinimapOverlayDisplay(miniMap, x, y, xScale, yScale, alpha) end

---@param toggle boolean
function SetMinimapRevealed(toggle) end

---@param toggle boolean
function SetMinimapSonarEnabled(toggle) end

---@param toggle boolean
function SetMinimapSonarSweep(toggle) end

---@param toggle boolean
function SetMissionFlag(toggle) end

---@param p0 boolean
---@param name string
function SetMissionName(p0, name) end

---@param p0 boolean
---@param name string
function SetMissionName_2(p0, name) end

---@param p1 boolean
---@return number
function SetMissionTrainAsNoLongerNeeded(p1) end

---@param train number
---@param x number
---@param y number
---@param z number
function SetMissionTrainCoords(train, x, y, z) end

---@param toggle boolean
function SetMobilePhoneDofState(toggle) end

---@param posX number
---@param posY number
---@param posZ number
function SetMobilePhonePosition(posX, posY, posZ) end

---@param state boolean
function SetMobilePhoneRadioState(state) end

---@param rotX number
---@param rotY number
---@param rotZ number
---@param p3 number
function SetMobilePhoneRotation(rotX, rotY, rotZ, p3) end

---@param scale number
function SetMobilePhoneScale(scale) end

---@param toggle boolean
function SetMobilePhoneUnk(toggle) end

---@param toggle boolean
function SetMobileRadioEnabledDuringGameplay(toggle) end

---@param model string|Hash
function SetModelAsNoLongerNeeded(model) end

---@param modelHash string|Hash
---@param ratePerSecond number
---@param headlightRotation number
---@param invertRotation boolean
function SetModelHeadlightConfiguration(modelHash, ratePerSecond, headlightRotation, invertRotation) end

---@param shootingPed number
---@param targetPed number
---@param targetVehicle number
---@param x number
---@param y number
---@param z number
function SetMountedWeaponTarget(shootingPed, targetPed, targetVehicle, x, y, z) end

function SetMouseCursorActiveThisFrame() end

---@param style number
function SetMouseCursorSprite(style) end

---@param style number
function SetMouseCursorStyle(style) end

function SetMouseCursorThisFrame() end

---@param isVisible boolean
function SetMouseCursorVisible(isVisible) end

---@param isVisible boolean
function SetMouseCursorVisibleInMenus(isVisible) end

---@param ped Ped
---@param name string
function SetMovementModeOverride(ped, name) end

---@param gamerTagId number
---@param toggle boolean
function SetMpGamerHealthBarDisplay(gamerTagId, toggle) end

---@param gamerTagId number
---@param health number
---@param maximumHealth number
function SetMpGamerHealthBarMax(gamerTagId, health, maximumHealth) end

---@param gamerTagId number
---@param toggle boolean
function SetMpGamerTag(gamerTagId, toggle) end

---@param gamerTagId number
---@param component number
---@param alpha number
function SetMpGamerTagAlpha(gamerTagId, component, alpha) end

---@param gamerTagId number
---@param _string string
function SetMpGamerTagBigText(gamerTagId, _string) end

---@param gamerTagId number
---@param _string string
function SetMpGamerTagChatting(gamerTagId, _string) end

---@param player Player
---@param username string
---@param crewIsPrivate boolean
---@param crewIsRockstar boolean
---@param crewName string
---@param crewRank number
---@param crewR number
---@param crewG number
---@param crewB number
function SetMpGamerTagColor(player, username, crewIsPrivate, crewIsRockstar, crewName, crewRank, crewR, crewG, crewB) end

---@param gamerTagId number
---@param component number
---@param hudColorIndex number
function SetMpGamerTagColour(gamerTagId, component, hudColorIndex) end

---@param gamerTagId number
---@param toggle boolean
function SetMpGamerTagDisablePlayerHealthSync(gamerTagId, toggle) end

---@param gamerTagId number
---@param toggle boolean
function SetMpGamerTagEnabled(gamerTagId, toggle) end

---@param gamerTagId number
---@param hudColorIndex number
function SetMpGamerTagHealthBarColor(gamerTagId, hudColorIndex) end

---@param gamerTagId number
---@param hudColorIndex number
function SetMpGamerTagHealthBarColour(gamerTagId, hudColorIndex) end

---@param gamerTagId number
---@param toggle boolean
function SetMpGamerTagIcons(gamerTagId, toggle) end

---@param gamerTagId number
---@param count number
function SetMpGamerTagMpBagLargeCount(gamerTagId, count) end

---@param gamerTagId number
---@param _string string
function SetMpGamerTagName(gamerTagId, _string) end

---@param gamerTagId number
---@param health number
---@param maximumHealth number
function SetMpGamerTagOverridePlayerHealth(gamerTagId, health, maximumHealth) end

---@param gamerTagId number
---@param count number
function SetMpGamerTagUnk(gamerTagId, count) end

---@param gamerTagId number
---@param toggle boolean
function SetMpGamerTagUseVehicleHealth(gamerTagId, toggle) end

---@param gamerTagId number
---@param component number
---@param toggle boolean
function SetMpGamerTagVisibility(gamerTagId, component, toggle) end

---@param gamerTagId number
---@param toggle boolean
function SetMpGamerTagVisibilityAll(gamerTagId, toggle) end

---@param gamerTagId number
---@param wantedlvl number
function SetMpGamerTagWantedLevel(gamerTagId, wantedlvl) end

---@param gamerTagId number
---@param toggle boolean
function SetMpGamerTag_(gamerTagId, toggle) end

---@param enabled boolean
function SetMpGamerTagsUseVehicleBehavior(enabled) end

---@param distance number
function SetMpGamerTagsVisibleDistance(distance) end

function SetMultiplayerBankCash() end

---@param p0 number
---@param p1 number
function SetMultiplayerHudCash(p0, p1) end

function SetMultiplayerWalletCash() end

---@param toggle boolean
function SetNetworkCutsceneEntities(toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetNetworkEnableVehiclePositionCorrection(vehicle, toggle) end

---@param netId number
---@param player Player
---@param toggle boolean
function SetNetworkIdAlwaysExistsForPlayer(netId, player, toggle) end

---@param netId number
---@param toggle boolean
function SetNetworkIdCanMigrate(netId, toggle) end

---@param netId number
---@param toggle boolean
function SetNetworkIdExistsOnAllMachines(netId, toggle) end

---@param netId number
---@param player Player
---@param toggle boolean
function SetNetworkIdSyncToPlayer(netId, player, toggle) end

---@param netId number
---@param p1 boolean
---@param p2 boolean
function SetNetworkIdVisibleInCutscene(netId, p1, p2) end

---@param vehicle Vehicle
---@param toggle boolean
function SetNetworkObjectNonContact(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetNetworkVehicleAsGhost(vehicle, toggle) end

---@param vehicle Vehicle
---@param multiplier number
function SetNetworkVehicleBlenderDistanceMultiplier(vehicle, multiplier) end

---@param vehicle Vehicle
---@param multiplier number
function SetNetworkVehiclePositionUpdateMultiplier(vehicle, multiplier) end

---@param netId number
---@param time number
function SetNetworkVehicleRespotTimer(netId, time) end

---@param x number
---@param y number
function SetNewWaypoint(x, y) end

---@param p0 number
function SetNextDesiredMoveState(p0) end

---@param modifierName string
function SetNextPlayerTcmodifier(modifierName) end

function SetNextRespawnToCustom() end

---@param toggle boolean
function SetNightvision(toggle) end

---@param vehicle Vehicle
---@param isActive boolean
function SetNitrousIsActive(vehicle, isActive) end

---@param toggle boolean
function SetNoLoadingScreen(toggle) end

---@param toggle boolean
function SetNoiseoveride(toggle) end

---@param value number
function SetNoisinessoveride(value) end

---@param toggle boolean
function SetNorthYanktonMap(toggle) end

---@param hudColorIndex number
function SetNotificationBackgroundColor(hudColorIndex) end

---@param hudColor number
function SetNotificationColorNext(hudColor) end

---@param red number
---@param green number
---@param blue number
---@param alpha number
function SetNotificationFlashColor(red, green, blue, alpha) end

---@param textureDict string
---@param textureName string
---@param flash boolean
---@param iconType number
---@param sender string
---@param subject string
---@return number
function SetNotificationMessage(textureDict, textureName, flash, iconType, sender, subject) end

---@param picTxd string
---@param picTxn string
---@param flash boolean
---@param iconType number
---@param nameStr string
---@param subtitleStr string
---@param duration number
---@param crewPackedStr string
---@return number
function SetNotificationMessageClanTag(picTxd, picTxn, flash, iconType, nameStr, subtitleStr, duration, crewPackedStr) end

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
function SetNotificationMessageClanTag_2(picTxd, picTxn, flash, iconType1, nameStr, subtitleStr, duration, crewPackedStr, iconType2, textColor) end

---@param statTitle string
---@param iconEnum number
---@param stepVal boolean
---@param barValue number
---@param isImportant boolean
---@param picTxd string
---@param picTxn string
---@return number
function SetNotificationMessage_2(statTitle, iconEnum, stepVal, barValue, isImportant, picTxd, picTxn) end

---@param txdName string
---@param textureName string
---@param flash boolean
---@param iconType number
---@param sender string
---@param subject string
---@return number
function SetNotificationMessage_3(txdName, textureName, flash, iconType, sender, subject) end

---@param picTxd string
---@param picTxn string
---@param flash boolean
---@param iconType number
---@param nameStr string
---@param subtitleStr string
---@param durationMultiplier number
---@return number
function SetNotificationMessage_4(picTxd, picTxn, flash, iconType, nameStr, subtitleStr, durationMultiplier) end

---@param text string
function SetNotificationTextEntry(text) end

---@param hasFocus boolean
---@param hasCursor boolean
function SetNuiFocus(hasFocus, hasCursor) end

---@param keepInput boolean
function SetNuiFocusKeepInput(keepInput) end

---@param zIndex number
function SetNuiZindex(zIndex) end

---@param value number
function SetNumberOfParkedVehicles(value) end

---@param object Object
---@param toggle boolean
function SetObjectAllowLowLodBuoyancy(object, toggle) end

---@param object Object
function SetObjectAsNoLongerNeeded(object) end

---@param object Object
---@param toggle boolean
function SetObjectCanClimbOn(object, toggle) end

---@param object Object
---@param toggle boolean
---@param R number
---@param G number
---@param B number
function SetObjectColour(object, toggle, R, G, B) end

---@param object Object
---@param toggle boolean
function SetObjectForceVehiclesToAvoid(object, toggle) end

---@param object Object
---@param p1 boolean
---@param r number
---@param g number
---@param b number
---@return number
function SetObjectLightColor(object, p1, r, g, b) end

---@param object Object
---@param mass number
---@param gravityFactor number
---@param linearC number
---@param linearV number
---@param linearV2 number
---@param angularC number
---@param angularV number
---@param angularV2 number
---@param p9 number
---@param maxAngSpeed number
---@param buoyancyFactor number
function SetObjectPhysicsParams(object, mass, gravityFactor, linearC, linearV, linearV2, angularC, angularV, angularV2, p9, maxAngSpeed, buoyancyFactor) end

---@param object Object
---@param toggle boolean
function SetObjectSomething(object, toggle) end

---@param object Object
---@param duration number
function SetObjectStuntPropDuration(object, duration) end

---@param object Object
---@param intensity number
function SetObjectStuntPropSpeedup(object, intensity) end

---@param object Object
---@param targettable boolean
function SetObjectTargettable(object, targettable) end

---@param object Object
---@param setFlag34 boolean
---@param setFlag35 boolean
function SetObjectTargettableByPlayer(object, setFlag34, setFlag35) end

---@param object Object
---@param textureVariation number
function SetObjectTextureVariant(object, textureVariation) end

---@param object Object
---@param textureVariation number
function SetObjectTextureVariation(object, textureVariation) end

---@param vehicle Vehicle
---@param toggle boolean
function SetOpenRearDoorsOnExplosion(vehicle, toggle) end

---@param vehicle Vehicle
---@param extend boolean
function SetOppressorTransformState(vehicle, extend) end

---@param vehicle Vehicle
---@param override boolean
function SetOverrideNitrousLevel(vehicle, override) end

---@param weatherType string
function SetOverrideWeather(weatherType) end

---@param padIndex number
---@param duration number
---@param frequency number
function SetPadShake(padIndex, duration, frequency) end
