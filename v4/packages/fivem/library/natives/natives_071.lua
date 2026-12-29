---@meta

---@param disable boolean
function SetTextChatUnk(disable) end

---@param red number
---@param green number
---@param blue number
---@param alpha number
function SetTextColour(red, green, blue, alpha) end

---@param inputType string
function SetTextComponentFormat(inputType) end

function SetTextDropShadow() end

---@param distance number
---@param r number
---@param g number
---@param b number
---@param a number
function SetTextDropshadow(distance, r, g, b, a) end

---@param p0 number
---@param r number
---@param g number
---@param b number
---@param a number
function SetTextEdge(p0, r, g, b, a) end

---@param text string
function SetTextEntry(text) end

---@param text string
function SetTextEntryForWidth(text) end

---@param GxtEntry string
function SetTextEntry_2(GxtEntry) end

---@param fontType number
function SetTextFont(fontType) end

---@param entry string
function SetTextGxtEntry(entry) end

---@param state boolean
function SetTextInputBoxEnabled(state) end

---@param justifyType number
function SetTextJustification(justifyType) end

---@param p0 number
function SetTextLeading(p0) end

function SetTextOutline() end

---@param p0 boolean
function SetTextProportional(p0) end

---@param renderId number
function SetTextRenderId(renderId) end

---@param toggle boolean
function SetTextRightJustify(toggle) end

---@param scale number
---@param size number
function SetTextScale(scale, size) end

---@param start number
---@param _end number
function SetTextWrap(start, _end) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param modelHash string|Hash
---@param textureVariation number
---@return boolean
function SetTextureVariationOfClosestObjectOfType(x, y, z, radius, modelHash, textureVariation) end

---@param distance number
function SetThirdPersonAimCamNearClip(distance) end

---@param distance number
function SetThirdPersonAimCamNearClipThisUpdate(distance) end

---@param toggle boolean
function SetThisScriptCanBePaused(toggle) end

---@param toggle boolean
function SetThisScriptCanRemoveBlipsCreatedByAnyScript(toggle) end

---@param priority number
function SetThreadPriority(priority) end

---@param ped Ped
---@param toggle boolean
function SetTimeExclusiveDisplayTexture(ped, toggle) end

---@param p0 boolean
---@param p1 boolean
function SetTimeIdleDrop(p0, p1) end

---@param timeScale number
function SetTimeScale(timeScale) end

---@param modifierName string
function SetTimecycleModifier(modifierName) end

---@param strength number
function SetTimecycleModifierStrength(strength) end

---@param modifierName string
---@param varName string
---@param value1 number
---@param value2 number
function SetTimecycleModifierVar(modifierName, varName, value1, value2) end

---@param toggle boolean
function SetToggleMinimapHeistIsland(toggle) end

---@param vehicle Vehicle
---@param position number
function SetTowTruckCraneHeight(vehicle, position) end

---@param vehicle Vehicle
---@param position number
function SetTowTruckCraneRaised(vehicle, position) end

---@param track number
---@param brakingDistance number
function SetTrackBrakingDistance(track, brakingDistance) end

---@param track number
---@param enabled boolean
function SetTrackEnabled(track, enabled) end

---@param junctionIndex number
---@param state boolean
---@return boolean
function SetTrackJunctionActive(junctionIndex, state) end

---@param track number
---@param newSpeed number
function SetTrackMaxSpeed(track, newSpeed) end

---@param point number
---@param x number
---@param y number
---@param z number
---@param radius number
function SetTrackedPointInfo(point, x, y, z, radius) end

---@param vehicle Vehicle
---@param enabled boolean
function SetTrailerAttachmentEnabled(vehicle, enabled) end

---@param vehicle Vehicle
---@param p1 number
function SetTrailerInverseMassScale(vehicle, p1) end

function SetTrailerLegsLowered() end

---@param vehicle Vehicle
function SetTrailerLegsRaised(vehicle) end

---@param train number
---@param speed number
function SetTrainCruiseSpeed(train, speed) end

---@param train number
---@param doorIndex number
---@param ratio number
function SetTrainDoorOpenRatio(train, doorIndex, ratio) end

---@param train number
---@param speed number
function SetTrainSpeed(train, speed) end

---@param train number
---@param state number
function SetTrainState(train, state) end

---@param train number
---@param state boolean
function SetTrainStopAtStations(train, state) end

---@param trackIndex number
---@param frequency number
function SetTrainTrackSpawnFrequency(trackIndex, frequency) end

---@param forceOpen boolean
function SetTrainsForceDoorsOpen(forceOpen) end

---@param vehicle Vehicle
---@param transformRate number
function SetTransformRateForAnimation(vehicle, transformRate) end

---@param vehicle Vehicle
---@param useAlternateInput boolean
function SetTransformToSubmarineUsesAlternateInput(vehicle, useAlternateInput) end

---@param transitionTime number
function SetTransitionOutOfTimecycleModifier(transitionTime) end

---@param modifierName string
---@param transition number
function SetTransitionTimecycleModifier(modifierName, transition) end

---@param toggle boolean
function SetTvAudioFrontend(toggle) end

---@param channel number
function SetTvChannel(channel) end

---@param tvChannel number
---@param playlistName string
---@param restart boolean
function SetTvChannelPlaylist(tvChannel, playlistName, restart) end

---@param tvChannel number
---@param playlistName string
---@param hour number
function SetTvChannelPlaylistAtHour(tvChannel, playlistName, hour) end

---@param volume number
function SetTvVolume(volume) end

---@param vehicle Vehicle
---@param wheelIndex number
---@param health number
function SetTyreHealth(vehicle, wheelIndex, health) end

---@param vehicle Vehicle
---@param wheelIndex number
---@param multiplier number
function SetTyreSoftnessMultiplier(vehicle, wheelIndex, multiplier) end

---@param vehicle Vehicle
---@param wheelIndex number
---@param multiplier number
function SetTyreTractionLossMultiplier(vehicle, wheelIndex, multiplier) end

---@param vehicle Vehicle
---@param wheelIndex number
---@param multiplier number
function SetTyreWearMultiplier(vehicle, wheelIndex, multiplier) end

---@param order number
function SetUiLayer(order) end

---@param vehicle Vehicle
---@param useAlternateInput boolean
function SetUnkBoolN_0x102ForSubmarineVehicleTask(vehicle, useAlternateInput) end

---@param vehicle Vehicle
---@param transformRate number
function SetUnkFloatN_0x104ForSubmarineVehicleTask(vehicle, transformRate) end

---@param value boolean
function SetUnkGlobalBoolRelatedToDamage(value) end

---@param flag number
function SetUnkMapFlag(flag) end

function SetUseHiDof() end

function SetUseHiDofInCutscene() end

---@param vehicle Vehicle
---@param toggle boolean
function SetUseHigherVehicleJumpForce(vehicle, toggle) end

---@param toggle boolean
function SetUseIslandMap(toggle) end

---@param toggle boolean
function SetUseWaypointAsDestination(toggle) end

---@param toggle boolean
function SetUserRadioControlEnabled(toggle) end

---@param p0 number
---@param p1? number
---@return boolean
---@return number
function SetUseridsUihidden(p0, p1) end

---@param variableName string
---@param value number
function SetVariableOnCutsceneAudio(variableName, value) end

---@param soundId number
---@param variableName string
---@param value number
function SetVariableOnSound(soundId, variableName, value) end

---@param p0 string
---@param p1 number
function SetVariableOnStream(p0, p1) end

---@param variableName string
---@param value number
function SetVariableOnUnderWaterStream(variableName, value) end

---@param vehicle Vehicle
function SetVehHasRadioOverride(vehicle) end

---@param vehicle Vehicle
---@param radioStation string
function SetVehRadioStation(vehicle, radioStation) end

---@param vehicle Vehicle
---@param actHighSpeed boolean
function SetVehicleActAsIfHighSpeedForFragSmashing(vehicle, actHighSpeed) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleActiveDuringPlayback(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleActiveForPedNavigation(vehicle, toggle) end

---@param vehicle Vehicle
---@param state boolean
function SetVehicleAlarm(vehicle, state) end

---@param vehicle Vehicle
---@param time number
function SetVehicleAlarmTimeLeft(vehicle, time) end

---@param vehicle Vehicle
---@param toggle boolean
---@param p2 boolean
function SetVehicleAllowHomingMissleLockon(vehicle, toggle, p2) end

---@param veh number
---@param toggle boolean
function SetVehicleAllowNoPassengersLockon(veh, toggle) end

---@param vehicle Vehicle
function SetVehicleAsNoLongerNeeded(vehicle) end

---@param vehicle Vehicle
---@param gameObjectName string
function SetVehicleAudio(vehicle, gameObjectName) end

---@param vehicle Vehicle
---@param intensity number
function SetVehicleAudioBodyDamageFactor(vehicle, intensity) end

---@param vehicle Vehicle
---@param damageFactor number
function SetVehicleAudioEngineDamageFactor(vehicle, damageFactor) end

---@param vehicle Vehicle
---@param value boolean
function SetVehicleAutoRepairDisabled(vehicle, value) end

---@param vehicle Vehicle
---@param p1 boolean
---@param p2 number
---@return number
function SetVehicleAutomaticallyAttaches(vehicle, p1, p2) end

---@param vehicle Vehicle
---@param value number
function SetVehicleBodyHealth(vehicle, value) end

---@param aircraft number
---@param bombCount number
function SetVehicleBombCount(aircraft, bombCount) end

---@param aircraft number
---@param bombCount number
function SetVehicleBombs(aircraft, bombCount) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleBoostActive(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleBrake(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleBrakeLights(vehicle, toggle) end

---@param vehicle Vehicle
---@param position number
---@param p2 boolean
function SetVehicleBulldozerArmPosition(vehicle, position, p2) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleBurnout(vehicle, toggle) end

---@param vehicle Vehicle
---@param canBeLockedOn boolean
---@param unk boolean
function SetVehicleCanBeLockedOn(vehicle, canBeLockedOn, unk) end

---@param vehicle Vehicle
---@param state boolean
function SetVehicleCanBeTargetted(vehicle, state) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleCanBeUsedByFleeingPeds(vehicle, toggle) end

---@param vehicle Vehicle
---@param state boolean
function SetVehicleCanBeVisiblyDamaged(vehicle, state) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleCanBreak(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleCanDeformWheels(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleCanEngineOperateOnFire(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleCanLeakOil(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleCanLeakPetrol(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleCanSaveInGarage(vehicle, toggle) end

---@param vehicle Vehicle
---@param height number
function SetVehicleCeilingHeight(vehicle, height) end

---@param vehicle Vehicle
---@param value number
function SetVehicleCheatPowerIncrease(vehicle, value) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleCloseDoorDeferedAction(vehicle, toggle) end

---@param vehicle Vehicle
---@param clutch number
function SetVehicleClutch(vehicle, clutch) end

---@param vehicle Vehicle
---@param colorCombination number
function SetVehicleColourCombination(vehicle, colorCombination) end

---@param vehicle Vehicle
---@param colorPrimary number
---@param colorSecondary number
function SetVehicleColours(vehicle, colorPrimary, colorSecondary) end

---@param vehicle Vehicle
---@param state boolean
function SetVehicleControlsInverted(vehicle, state) end

---@param aircraft number
---@param count number
function SetVehicleCountermeasureCount(aircraft, count) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleCreatesMoneyPickupsWhenExploded(vehicle, toggle) end

---@param vehicle Vehicle
---@param gear number
function SetVehicleCurrentGear(vehicle, gear) end

---@param vehicle Vehicle
---@param rpm number
function SetVehicleCurrentRpm(vehicle, rpm) end

---@param vehicle Vehicle
---@param r number
---@param g number
---@param b number
function SetVehicleCustomPrimaryColour(vehicle, r, g, b) end

---@param vehicle Vehicle
---@param r number
---@param g number
---@param b number
function SetVehicleCustomSecondaryColour(vehicle, r, g, b) end

---@param vehicle Vehicle
---@param xOffset number
---@param yOffset number
---@param zOffset number
---@param damage number
---@param radius number
---@param focusOnModel boolean
function SetVehicleDamage(vehicle, xOffset, yOffset, zOffset, damage, radius, focusOnModel) end

---@param vehicle Vehicle
---@param p1 number
---@return number
function SetVehicleDamageModifier(vehicle, p1) end
