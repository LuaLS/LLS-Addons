---@meta

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleReduceGrip(vehicle, toggle) end

---@param vehicle Vehicle
---@param val number
function SetVehicleReduceTraction(vehicle, val) end

---@param vehicle Vehicle
---@param active boolean
function SetVehicleRocketBoostActive(vehicle, active) end

---@param vehicle Vehicle
---@param percentage number
function SetVehicleRocketBoostPercentage(vehicle, percentage) end

---@param vehicle Vehicle
---@param time number
function SetVehicleRocketBoostRefillTime(vehicle, time) end

---@param vehicle Vehicle
---@param value number
function SetVehicleRollBias(vehicle, value) end

---@param vehicle Vehicle
---@param livery number
function SetVehicleRoofLivery(vehicle, livery) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleRudderBroken(vehicle, toggle) end

---@param heli number
---@param toggle boolean
---@param canBeUsedByAI boolean
function SetVehicleSearchlight(heli, toggle, canBeUsedByAI) end

---@param vehicle Vehicle
---@param p1 number
---@param p2 number
function SetVehicleShadowEffect(vehicle, p1, p2) end

---@param driver number
---@param entity Entity
---@param xTarget number
---@param yTarget number
---@param zTarget number
function SetVehicleShootAtTarget(driver, entity, xTarget, yTarget, zTarget) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleSilent(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleSiren(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleSt(vehicle, toggle) end

---@param vehicle Vehicle
---@param soundName string
---@param setName string
function SetVehicleStartupRevSound(vehicle, soundName, setName) end

---@param vehicle Vehicle
---@param value number
function SetVehicleSteerBias(vehicle, value) end

---@param vehicle Vehicle
---@param angle number
function SetVehicleSteeringAngle(vehicle, angle) end

---@param vehicle Vehicle
---@param scalar number
function SetVehicleSteeringBiasScalar(vehicle, scalar) end

---@param vehicle Vehicle
---@param scale number
function SetVehicleSteeringScale(vehicle, scale) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleStrong(vehicle, toggle) end

---@param vehicle Vehicle
---@param newHeight number
function SetVehicleSuspensionHeight(vehicle, newHeight) end

---@param vehicle Vehicle
---@param position number
---@param p2 boolean
function SetVehicleTankTurretPosition(vehicle, position, p2) end

---@param vehicle Vehicle
---@param ped Ped
---@param toggle boolean
function SetVehicleTimedExplosion(vehicle, ped, toggle) end

---@param vehicle Vehicle
---@param position number
function SetVehicleTowTruckArmPosition(vehicle, position) end

---@param vehicle Vehicle
---@param state number
function SetVehicleTransformState(vehicle, state) end

---@param vehicle Vehicle
---@param pressure number
function SetVehicleTurboPressure(vehicle, pressure) end

---@param vehicle Vehicle
---@param speed number
function SetVehicleTurretSpeedThisFrame(vehicle, speed) end

---@param vehicle Vehicle
---@param index number
---@param toggle boolean
function SetVehicleTurretUnk(vehicle, index, toggle) end

---@param vehicle Vehicle
---@param index number
---@param onRim boolean
---@param p3 number
function SetVehicleTyreBurst(vehicle, index, onRim, p3) end

---@param vehicle Vehicle
---@param tyreIndex number
function SetVehicleTyreFixed(vehicle, tyreIndex) end

---@param vehicle Vehicle
---@param r number
---@param g number
---@param b number
function SetVehicleTyreSmokeColor(vehicle, r, g, b) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleTyresCanBurst(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleUndriveable(vehicle, toggle) end

---@param vehicle Vehicle
---@param multiplier number
function SetVehicleUnkDamageMultiplier(vehicle, multiplier) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleUseAlternateHandling(vehicle, toggle) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
---@return number
function SetVehicleUseCutsceneWheelCompression(p0, p1, p2, p3) end

---@param vehicle Vehicle
---@param bToggle boolean
function SetVehicleUseHornButtonForNitrous(vehicle, bToggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleUsePlayerLightSettings(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleUsesLargeRearRamp(vehicle, toggle) end

---@param vehicle Vehicle
---@param weaponIndex number
---@param ammoCount number
function SetVehicleWeaponCapacity(vehicle, weaponIndex, ammoCount) end

---@param vehicle Vehicle
---@param weaponIndex number
---@param ammoCount number
function SetVehicleWeaponRestrictedAmmo(vehicle, weaponIndex, ammoCount) end

---@param vehicle Vehicle
---@param weaponSlot number
function SetVehicleWeaponsDisabled(vehicle, weaponSlot) end

---@param vehicle Vehicle
---@param wheelIndex number
---@param pressure number
function SetVehicleWheelBrakePressure(vehicle, wheelIndex, pressure) end

---@param vehicle Vehicle
---@param wheelIndex number
---@param flags number
function SetVehicleWheelFlags(vehicle, wheelIndex, flags) end

---@param vehicle Vehicle
---@param wheelIndex number
---@param health number
function SetVehicleWheelHealth(vehicle, wheelIndex, health) end

---@param vehicle Vehicle
---@param wheelIndex number
---@param powered boolean
function SetVehicleWheelIsPowered(vehicle, wheelIndex, powered) end

---@param vehicle Vehicle
---@param wheelIndex number
---@param power number
function SetVehicleWheelPower(vehicle, wheelIndex, power) end

---@param vehicle Vehicle
---@param wheelIndex number
---@param value number
function SetVehicleWheelRimColliderSize(vehicle, wheelIndex, value) end

---@param vehicle Vehicle
---@param wheelIndex number
---@param speed number
function SetVehicleWheelRotationSpeed(vehicle, wheelIndex, speed) end

---@param vehicle Vehicle
---@param size number
---@return boolean
function SetVehicleWheelSize(vehicle, size) end

---@param vehicle Vehicle
---@param wheelIndex number
---@param value number
function SetVehicleWheelTireColliderSize(vehicle, wheelIndex, value) end

---@param vehicle Vehicle
---@param wheelIndex number
---@param value number
function SetVehicleWheelTireColliderWidth(vehicle, wheelIndex, value) end

---@param vehicle Vehicle
---@param wheelIndex number
---@param length number
function SetVehicleWheelTractionVectorLength(vehicle, wheelIndex, length) end

---@param vehicle Vehicle
---@param wheelType number
function SetVehicleWheelType(vehicle, wheelType) end

---@param vehicle Vehicle
---@param width number
---@return boolean
function SetVehicleWheelWidth(vehicle, width) end

---@param vehicle Vehicle
---@param wheelIndex number
---@param offset number
function SetVehicleWheelXOffset(vehicle, wheelIndex, offset) end

---@param vehicle Vehicle
---@param wheelIndex number
---@param value number
function SetVehicleWheelXrot(vehicle, wheelIndex, value) end

---@param vehicle Vehicle
---@param wheelIndex number
---@param value number
function SetVehicleWheelYRotation(vehicle, wheelIndex, value) end

---@param vehicle Vehicle
---@param state number
function SetVehicleWheelieState(vehicle, state) end

---@param vehicle Vehicle
---@param enabled boolean
function SetVehicleWheelsCanBreak(vehicle, enabled) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleWheelsCanBreakOffWhenBlowUp(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleWheelsDealDamage(vehicle, toggle) end

---@param vehicle Vehicle
---@param tint number
function SetVehicleWindowTint(vehicle, tint) end

---@param vehicle Vehicle
---@param color number
function SetVehicleXenonLightsColor(vehicle, color) end

---@param vehicle Vehicle
---@param color number
function SetVehicleXenonLightsColour(vehicle, color) end

---@param vehicle Vehicle
---@param red number
---@param green number
---@param blue number
function SetVehicleXenonLightsCustomColor(vehicle, red, green, blue) end

---@param gripFactor number
function SetVehicleXmasSnowFactor(gripFactor) end

---@param vehicle Vehicle
---@param angle number
function SetVerticalFlightPhase(vehicle, angle) end

---@param name string
---@param value number
function SetVisualSettingFloat(name, value) end

---@param entity Entity
---@param toggle boolean
function SetWaitForCollisionsBeforeProbe(entity, toggle) end

---@param player Player
---@param difficulty number
function SetWantedLevelDifficulty(player, difficulty) end

---@param player Player
---@param wantedLevel number
---@param lossTime number
function SetWantedLevelHiddenEvasionTime(player, wantedLevel, lossTime) end

---@param multiplier number
function SetWantedLevelMultiplier(multiplier) end

---@param entryLine1 string
---@param instructionalKey number
---@param entryLine2 string
---@param p3 boolean
---@param p4 number
---@param background string
---@param p6 string
---@param showBg boolean
---@param errorCode number
function SetWarningMessage(entryLine1, instructionalKey, entryLine2, p3, p4, background, p6, showBg, errorCode) end

---@param index number
---@param name string
---@param cash number
---@param rp number
---@param lvl number
---@param colour number
---@return boolean
function SetWarningMessageListRow(index, name, cash, rp, lvl, colour) end

---@param index number
---@param name string
---@param cash number
---@param rp number
---@param lvl number
---@param colour number
---@return boolean
function SetWarningMessageOptionItems(index, name, cash, rp, lvl, colour) end

---@param labelTitle string
---@param labelMsg string
---@param p2 number
---@param p3 number
---@param labelMsg2 string
---@param p5 boolean
---@param p6 number
---@param p7 number
---@param p8 string
---@param p9 string
---@param background boolean
---@param errorCode number
function SetWarningMessageWithAlert(labelTitle, labelMsg, p2, p3, labelMsg2, p5, p6, p7, p8, p9, background, errorCode) end

---@param titleMsg string
---@param entryLine1 string
---@param flags number
---@param promptMsg string
---@param p4 boolean
---@param p5 number
---@param background boolean
---@param showBg boolean
---@return number
function SetWarningMessageWithHeader(titleMsg, entryLine1, flags, promptMsg, p4, p5, background, showBg) end

---@param entryHeader string
---@param entryLine1 string
---@param instructionalKey number
---@param entryLine2 string
---@param p4 boolean
---@param p5 number
---@param p6 number
---@param p9 boolean
---@return number
---@return number
function SetWarningMessageWithHeaderAndSubstringFlags(entryHeader, entryLine1, instructionalKey, entryLine2, p4, p5, p6, p9) end

---@param headerTextLabel string
---@param line1TextLabel string
---@param buttonsBitField number
---@param buttonsBitFieldUpper number
---@param line2TextLabel string
---@param addNumber boolean
---@param numberToAdd number
---@param firstSubstring string
---@param secondSubstring string
---@param showBackground boolean
---@param errorCode number
function SetWarningMessageWithHeaderExtended(headerTextLabel, line1TextLabel, buttonsBitField, buttonsBitFieldUpper, line2TextLabel, addNumber, numberToAdd, firstSubstring, secondSubstring, showBackground, errorCode) end

---@param headerTextLabel string
---@param line1TextLabel string
---@param buttonsBitField number
---@param buttonsBitFieldUpper number
---@param line2TextLabel string
---@param addNumber boolean
---@param numberToAdd number
---@param firstSubstring string
---@param secondSubstring string
---@param showBackground boolean
---@param errorCode number
function SetWarningMessageWithHeaderUnk(headerTextLabel, line1TextLabel, buttonsBitField, buttonsBitFieldUpper, line2TextLabel, addNumber, numberToAdd, firstSubstring, secondSubstring, showBackground, errorCode) end

---@param titleMsg string
---@param entryLine1 string
---@param flags number
---@param promptMsg string
---@param p4 boolean
---@param p5 number
---@param background boolean
---@param showBg boolean
---@return number
function SetWarningMessage_2(titleMsg, entryLine1, flags, promptMsg, p4, p5, background, showBg) end

---@param entryHeader string
---@param entryLine1 string
---@param instructionalKey number
---@param entryLine2 string
---@param p4 boolean
---@param p5 number
---@param p6 number
---@param p9 boolean
---@return number
---@return number
function SetWarningMessage_3(entryHeader, entryLine1, instructionalKey, entryLine2, p4, p5, p6, p9) end

---@param minX number
---@param minY number
---@param maxX number
---@param maxY number
function SetWaterAreaClipRect(minX, minY, maxX, maxY) end

---@param waterQuad number
---@param a0 number
---@param a1 number
---@param a2 number
---@param a3 number
---@return boolean
function SetWaterQuadAlpha(waterQuad, a0, a1, a2, a3) end

---@param waterQuad number
---@param minX number
---@param minY number
---@param maxX number
---@param maxY number
---@return boolean
function SetWaterQuadBounds(waterQuad, minX, minY, maxX, maxY) end

---@param waterQuad number
---@param hasLimitedDepth boolean
---@return boolean
function SetWaterQuadHasLimitedDepth(waterQuad, hasLimitedDepth) end

---@param waterQuad number
---@param isInvisible boolean
---@return boolean
function SetWaterQuadIsInvisible(waterQuad, isInvisible) end

---@param waterQuad number
---@param level number
---@return boolean
function SetWaterQuadLevel(waterQuad, level) end

---@param waterQuad number
---@param noStencil boolean
---@return boolean
function SetWaterQuadNoStencil(waterQuad, noStencil) end

---@param waterQuad number
---@param _type number
---@return boolean
function SetWaterQuadType(waterQuad, _type) end

---@param waveQuad number
---@param amplitude number
---@return boolean
function SetWaveQuadAmplitude(waveQuad, amplitude) end

---@param waveQuad number
---@param minX number
---@param minY number
---@param maxX number
---@param maxY number
---@return boolean
function SetWaveQuadBounds(waveQuad, minX, minY, maxX, maxY) end

---@param waveQuad number
---@param directionX number
---@param directionY number
---@return boolean
function SetWaveQuadDirection(waveQuad, directionX, directionY) end

---@param intensity number
function SetWavesIntensity(intensity) end

function SetWaypointOff() end

---@param weaponHash string|Hash
---@param spread number
function SetWeaponAccuracySpread(weaponHash, spread) end

---@param ped Ped
---@param animStyle string|Hash
function SetWeaponAnimationOverride(ped, animStyle) end

---@param weaponHash string|Hash
---@param damageMultiplier number
function SetWeaponDamageModifier(weaponHash, damageMultiplier) end

---@param weaponHash string|Hash
---@param damageMultiplier number
function SetWeaponDamageModifierThisFrame(weaponHash, damageMultiplier) end

---@param weaponHash string|Hash
---@param multiplier number
function SetWeaponExplosionRadiusMultiplier(weaponHash, multiplier) end

---@param weaponObject number
---@param camoComponentHash string|Hash
---@param colorIndex number
function SetWeaponObjectLiveryColor(weaponObject, camoComponentHash, colorIndex) end

---@param weapon number
---@param tintIndex number
function SetWeaponObjectTintIndex(weapon, tintIndex) end

---@param weaponHash string|Hash
---@param amplitude number
function SetWeaponRecoilShakeAmplitude(weaponHash, amplitude) end

---@param ped Ped
---@return boolean
function SetWeaponSmokegrenadeAssigned(ped) end

---@param state boolean
function SetWeaponsNoAimBlocking(state) end

---@param state boolean
function SetWeaponsNoAutoreload(state) end

---@param state boolean
function SetWeaponsNoAutoswap(state) end

---@param index number
---@param typeName string
---@param timeMult number
---@return boolean
function SetWeatherCycleEntry(index, typeName, timeMult) end

---@param network boolean
function SetWeatherOwnedByNetwork(network) end

---@param weatherType string
function SetWeatherTypeNow(weatherType) end

---@param weatherType string
function SetWeatherTypeNowPersist(weatherType) end

---@param weatherType string
---@param time number
function SetWeatherTypeOverTime(weatherType, time) end

---@param weatherType string
---@param time number
function SetWeatherTypeOvertimePersist(weatherType, time) end

---@param weatherType string
function SetWeatherTypePersist(weatherType) end

---@param weatherType1 string|Hash
---@param weatherType2 string|Hash
---@param percentWeather2 number
function SetWeatherTypeTransition(weatherType1, weatherType2, percentWeather2) end

---@param scale number
function SetWetClothPinRadiusScale(scale) end

---@param p0 boolean
---@param p1 number
function SetWidescreenBorders(p0, p1) end

---@param p0 number
function SetWidescreenFormat(p0) end

---@param speed number
function SetWind(speed) end

---@param direction number
function SetWindDirection(direction) end

---@param speed number
function SetWindSpeed(speed) end

---@param zoneId number
---@param toggle boolean
function SetZoneEnabled(zoneId, toggle) end

---@param order number
function Set_2dLayer(order) end

---@param value number
function Settimera(value) end

---@param value number
function Settimerb(value) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@return number
function SetupShopPedApparelQuery(p0, p1, p2, p3) end

---@param character number
---@param p1 number
---@param p2 number
---@param p3 boolean
---@param p4 number
---@param componentId number
---@return number
function SetupShopPedApparelQueryTu(character, p1, p2, p3, p4, componentId) end
