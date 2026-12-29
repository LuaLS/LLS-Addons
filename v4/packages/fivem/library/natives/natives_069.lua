---@meta

---@param ped Ped
---@param weaponHash string|Hash
---@param camoComponentHash string|Hash
---@param colorIndex number
function SetPedWeaponLiveryColor(ped, weaponHash, camoComponentHash, colorIndex) end

---@param ped Ped
---@param clipSet string
function SetPedWeaponMovementClipset(ped, clipSet) end

---@param ped Ped
---@param weaponHash string|Hash
---@param tintIndex number
function SetPedWeaponTintIndex(ped, weaponHash, tintIndex) end

---@param ped Ped
function SetPedWetnessEnabledThisFrame(ped) end

---@param ped Ped
---@param height number
function SetPedWetnessHeight(ped, height) end

---@param toggle boolean
function SetPhoneLean(toggle) end

---@param entity Entity
---@param toggle boolean
function SetPickUpByCargobobDisabled(entity, toggle) end

---@param p0 number
function SetPickupAmmoAmountScaler(p0) end

---@param multiplier number
function SetPickupGenerationRangeMultiplier(multiplier) end

---@param p0 number
---@param p1 number
function SetPickupHiddenWhenUncollectable(p0, p1) end

---@param pickup Pickup
---@param duration number
function SetPickupRegenerationTime(pickup, duration) end

---@param cargobob number
---@param length1 number
---@param length2 number
---@param state boolean
function SetPickupRopeLengthForCargobob(cargobob, length1, length2, state) end

---@param p0 number
---@param p1 number
function SetPickupUncollectable(p0, p1) end

---@param plane number
---@param toggle boolean
function SetPlaneAvoidsOthers(plane, toggle) end

---@param plane number
---@param toggle boolean
function SetPlaneControlSectionsShouldBreakOffFromExplosions(plane, toggle) end

---@param vehicle Vehicle
---@param health number
function SetPlaneEngineHealth(vehicle, health) end

---@param plane number
---@param height number
function SetPlaneMinHeightAboveGround(plane, height) end

---@param plane number
---@param height number
function SetPlaneMinHeightAboveTerrain(plane, height) end

---@param plane number
---@param health number
function SetPlanePropellersHealth(plane, health) end

---@param vehicle Vehicle
---@param toggle boolean
function SetPlaneResistToExplosion(vehicle, toggle) end

---@param vehicle Vehicle
---@param damageSection number
---@param damageScale number
function SetPlaneSectionDamageScale(vehicle, damageSection, damageScale) end

---@param vehicle Vehicle
---@param multiplier number
function SetPlaneTurbulenceMultiplier(vehicle, multiplier) end

---@param vehicle Vehicle
---@param direction boolean
function SetPlaneVtolAnimationDisabled(vehicle, direction) end

---@param vehicle Vehicle
---@param angleRatio number
function SetPlaneVtolDesiredDirection(vehicle, angleRatio) end

---@param vehicle Vehicle
---@param angle number
function SetPlaneVtolDirection(vehicle, angle) end

---@param vehicle Vehicle
---@param speed number
function SetPlaybackSpeed(vehicle, speed) end

---@param vehicle Vehicle
---@param drivingStyle number
function SetPlaybackToUseAi(vehicle, drivingStyle) end

---@param vehicle Vehicle
---@param time number
---@param drivingStyle number
---@param p3 boolean
function SetPlaybackToUseAiTryToRevertBackLater(vehicle, time, drivingStyle, p3) end

---@param player Player
---@param zoneId number
---@param enable boolean
function SetPlayerAirDefenseZoneFlag(player, zoneId, enable) end

---@param ped Ped
---@param isAngry boolean
function SetPlayerAngry(ped, isAngry) end

---@param x number
---@param y number
function SetPlayerBlipPositionThisFrame(x, y) end

---@param player Player
---@param state boolean
function SetPlayerBluetoothState(player, state) end

---@param player Player
---@param toggle boolean
function SetPlayerCanBeHassledByGangs(player, toggle) end

---@param player Player
---@param toggle boolean
function SetPlayerCanDoDriveBy(player, toggle) end

---@param player Player
---@param enabled boolean
function SetPlayerCanLeaveParachuteSmokeTrail(player, enabled) end

---@param player Player
---@param toggle boolean
function SetPlayerCanUseCover(player, toggle) end

---@param cash number
---@param bank number
function SetPlayerCashChange(cash, bank) end

---@param value number
function SetPlayerClothLockCounter(value) end

---@param index number
function SetPlayerClothPackageIndex(index) end

---@param player Player
---@param p1 number
function SetPlayerClothPinFrames(player, p1) end

---@overload fun(player: string, bHasControl: boolean, flags: number)
---@param player Player
---@param bHasControl boolean
---@param flags number
function SetPlayerControl(player, bHasControl, flags) end

---@param playerSrc string
---@param radius number
function SetPlayerCullingRadius(playerSrc, radius) end

---@param player Player
---@param distance number
function SetPlayerFallDistance(player, distance) end

---@param player Player
---@param toggle boolean
function SetPlayerForceSkipAimIntro(player, toggle) end

---@param player Player
---@param toggle boolean
function SetPlayerForcedAim(player, toggle) end

---@param player Player
---@param toggle boolean
function SetPlayerForcedZoom(player, toggle) end

---@param player Player
function SetPlayerHasReserveParachute(player) end

---@param player Player
---@param limit number
function SetPlayerHealthRechargeLimit(player, limit) end

---@param player Player
---@param regenRate number
function SetPlayerHealthRechargeMultiplier(player, regenRate) end

---@param player Player
---@param p1 boolean
function SetPlayerHomingRocketDisabled(player, p1) end

---@return number
function SetPlayerInvertedUp() end

---@overload fun(player: string, bInvincible: boolean)
---@param player Player
---@param bInvincible boolean
function SetPlayerInvincible(player, bInvincible) end

---@param player Player
---@param toggle boolean
function SetPlayerInvincibleKeepRagdollEnabled(player, toggle) end

---@param player Player
---@param toggle boolean
function SetPlayerInvisibleLocally(player, toggle) end

---@param toggle boolean
function SetPlayerIsInAnimalForm(toggle) end

---@param toggle boolean
function SetPlayerIsInDirectorMode(toggle) end

---@param height number
function SetPlayerKillFallHeight(height) end

---@param player Player
---@param toggle boolean
function SetPlayerLeavePedBehind(player, toggle) end

---@param player Player
---@param toggle boolean
function SetPlayerLockon(player, toggle) end

---@param player Player
---@param range number
function SetPlayerLockonRangeOverride(player, range) end

---@param player Player
---@param value number
function SetPlayerMaxArmour(player, value) end

---@param playerId Player
---@param maxStamina number
---@return boolean
function SetPlayerMaxStamina(playerId, maxStamina) end

---@param player Player
function SetPlayerMayNotEnterAnyVehicle(player) end

---@param player Player
---@param vehicle Vehicle
function SetPlayerMayOnlyEnterThisVehicle(player, vehicle) end

---@param player Player
---@param modifier number
function SetPlayerMeleeWeaponDamageModifier(player, modifier) end

---@param player Player
---@param modifier number
function SetPlayerMeleeWeaponDefenseModifier(player, modifier) end

---@overload fun(player: string, model: string|Hash)
---@param player Player
---@param model string|Hash
function SetPlayerModel(player, model) end

---@param playerSrc string
---@param name string
---@return boolean
function SetPlayerName(playerSrc, name) end

---@param player Player
---@param multiplier number
function SetPlayerNoiseMultiplier(player, multiplier) end

---@param player Player
---@param model string|Hash
function SetPlayerParachuteModelOverride(player, model) end

---@param player Player
---@param model string|Hash
function SetPlayerParachutePackModelOverride(player, model) end

---@param player Player
---@param tintIndex number
function SetPlayerParachutePackTintIndex(player, tintIndex) end

---@param player Player
---@param r number
---@param g number
---@param b number
function SetPlayerParachuteSmokeTrailColor(player, r, g, b) end

---@param player Player
---@param tintIndex number
function SetPlayerParachuteTintIndex(player, tintIndex) end

---@param player Player
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 boolean
function SetPlayerParachuteVariationOverride(player, p1, p2, p3, p4) end

---@param player Player
---@param model string|Hash
function SetPlayerReserveParachuteModelOverride(player, model) end

---@param player Player
---@param index number
function SetPlayerReserveParachuteTintIndex(player, index) end

---@param player Player
---@param flags number
function SetPlayerResetFlagPreferRearSeats(player, flags) end

---@param toggle boolean
function SetPlayerRockstarEditorDisabled(toggle) end

---@param playerSrc string
---@param bucket number
function SetPlayerRoutingBucket(playerSrc, bucket) end

---@param style number
function SetPlayerShortSwitchStyle(style) end

---@param player Player
---@param toggle boolean
function SetPlayerSimulateAiming(player, toggle) end

---@param player Player
---@param multiplier number
function SetPlayerSneakingNoiseMultiplier(player, multiplier) end

---@param player Player
---@param toggle boolean
function SetPlayerSprint(player, toggle) end

---@param playerId Player
---@param stamina number
---@return boolean
function SetPlayerStamina(playerId, stamina) end

---@param player Player
---@param value number
function SetPlayerStealthPerceptionModifier(player, value) end

---@param name string
function SetPlayerSwitchEstablishingShot(name) end

---@param cameraCoordX number
---@param cameraCoordY number
---@param cameraCoordZ number
---@param camRotationX number
---@param camRotationY number
---@param camRotationZ number
---@param camFov number
---@param camFarClip number
---@param rotationOrder number
function SetPlayerSwitchOutro(cameraCoordX, cameraCoordY, cameraCoordZ, camRotationX, camRotationY, camRotationZ, camFov, camFarClip, rotationOrder) end

---@param player Player
---@param state boolean
function SetPlayerTalkingOverride(player, state) end

---@param targetLevel number
function SetPlayerTargetLevel(targetLevel) end

---@param targetMode number
function SetPlayerTargetingMode(targetMode) end

---@param value number
function SetPlayerTcmodifierTransition(value) end

---@param player Player
---@param team number
function SetPlayerTeam(player, team) end

---@param player Player
---@param percentage number
---@return number
function SetPlayerUnderwaterTimeRemaining(player, percentage) end

---@param vehicle Vehicle
---@param active boolean
function SetPlayerVehicleAlarmAudioActive(vehicle, active) end

---@param player Player
---@param modifier number
function SetPlayerVehicleDamageModifier(player, modifier) end

---@param player Player
---@param modifier number
function SetPlayerVehicleDefenseModifier(player, modifier) end

---@param player Player
---@param toggle boolean
function SetPlayerVisibleLocally(player, toggle) end

---@param player Player
---@param p2 boolean
---@param p3 boolean
---@return vector3
function SetPlayerWantedCentrePosition(player, p2, p3) end

---@overload fun(player: string, wantedLevel: number, delayedResponse: boolean)
---@param player Player
---@param wantedLevel number
---@param delayedResponse boolean
function SetPlayerWantedLevel(player, wantedLevel, delayedResponse) end

---@param player Player
---@param wantedLevel number
---@param delayedResponse boolean
function SetPlayerWantedLevelNoDrop(player, wantedLevel, delayedResponse) end

---@param player Player
---@param p1 boolean
function SetPlayerWantedLevelNow(player, p1) end

---@param player Player
---@param modifier number
function SetPlayerWeaponDamageModifier(player, modifier) end

---@param player Player
---@param modifier number
function SetPlayerWeaponDefenseModifier(player, modifier) end

---@param player Player
---@param modifier number
function SetPlayerWeaponDefenseModifier_2(player, modifier) end

---@param toggle boolean
function SetPlayerpadShakesWhenControllerDisabled(toggle) end

---@param vehicle Vehicle
function SetPlayersLastVehicle(vehicle) end

---@param isActive boolean
function SetPmWarningscreenActive(isActive) end

---@param vehicle Vehicle
---@param p1 boolean
function SetPoliceFocusWillTrackVehicle(vehicle, p1) end

---@param player Player
---@param toggle boolean
function SetPoliceIgnorePlayer(player, toggle) end

---@param toggle boolean
function SetPoliceRadarBlips(toggle) end

---@param x number
---@param y number
---@param z number
---@param min number
---@param max number
function SetPopControlSphereThisFrame(x, y, z, min, max) end

---@param oldPortalSettingsName string
---@param newPortalSettingsName string
function SetPortalSettingsOverride(oldPortalSettingsName, newPortalSettingsName) end

---@param speakerConversationIndex number
---@param x number
---@param y number
---@param z number
function SetPositionForNullConvPed(speakerConversationIndex, x, y, z) end

---@param enabled boolean
function SetPositionedPlayerVehicleRadioEmitterEnabled(enabled) end

function SetProfileSettingPrologueComplete() end

---@param name string
function SetPtfxAssetNextCall(name) end

---@param oldAsset string
---@param newAsset string
function SetPtfxAssetOld_2New(oldAsset, newAsset) end

---@param toggle boolean
function SetRaceTrackRender(toggle) end

function SetRadarAsExteriorThisFrame() end

---@param interior string|Hash
---@param x number
---@param y number
---@param heading number
---@param zoom number
function SetRadarAsInteriorThisFrame(interior, x, y, heading, zoom) end

---@param toggleBigMap boolean
---@param showFullMap boolean
function SetRadarBigmapEnabled(toggleBigMap, showFullMap) end

---@param zoomLevel number
function SetRadarZoom(zoomLevel) end

---@param zoom number
function SetRadarZoomLevelThisFrame(zoom) end

---@param zoom number
function SetRadarZoomPrecise(zoom) end

---@param blip Blip
---@param zoom number
function SetRadarZoomToBlip(blip, zoom) end

---@param zoom number
function SetRadarZoomToDistance(zoom) end

---@param toggle boolean
function SetRadioAutoUnfreeze(toggle) end
