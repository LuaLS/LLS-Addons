---@meta

---@param vehicle Vehicle
---@return number
function GetVehicleNumberOfBrokenOffBones(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleNumberOfPassengers(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleNumberOfWheels(vehicle) end

---@param vehicle Vehicle
---@return string
function GetVehicleNumberPlateText(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleNumberPlateTextIndex(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleOilLevel(vehicle) end

---@param vehicle Vehicle
---@param entity? Entity
---@return boolean
---@return number
function GetVehicleOwner(vehicle, entity) end

---@param vehicle Vehicle
---@return number
function GetVehiclePaintFade(vehicle) end

---@param ped Ped
---@return number
function GetVehiclePedIsEntering(ped) end

---@param ped Ped
---@param lastVehicle boolean
---@return Vehicle
function GetVehiclePedIsIn(ped, lastVehicle) end

---@param ped Ped
---@return number
function GetVehiclePedIsTryingToEnter(ped) end

---@param ped Ped
---@return Vehicle
function GetVehiclePedIsUsing(ped) end

---@param vehicle Vehicle
---@return number
function GetVehiclePetrolTankHealth(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehiclePlateType(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleRadioStationIndex(vehicle) end

---@param recording number
---@param script string
---@return number
function GetVehicleRecordingId(recording, script) end

---@param vehicle Vehicle
---@return number
function GetVehicleRoofLivery(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleRoofLiveryCount(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleSteeringAngle(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleSteeringScale(vehicle) end

---@param vehicle Vehicle
---@return vector3
---@return vector3
function GetVehicleSuspensionBounds(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleSuspensionHeight(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleThrottleOffset(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleTopSpeedModifier(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleTotalRepairs(vehicle) end

---@param vehicle Vehicle
---@param trailer? number
---@return boolean
---@return number
function GetVehicleTrailerVehicle(vehicle, trailer) end

---@param vehicle Vehicle
---@return number
function GetVehicleTurboPressure(vehicle) end

---@param vehicle Vehicle
---@return string
function GetVehicleType(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleTypeRaw(vehicle) end

---@param vehicle Vehicle
---@return number
---@return number
---@return number
function GetVehicleTyreSmokeColor(vehicle) end

---@param vehicle Vehicle
---@return boolean
function GetVehicleTyresCanBurst(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleWaypointProgress(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleWaypointTargetPoint(vehicle) end

---@param vehicle Vehicle
---@param weaponIndex number
---@return number
function GetVehicleWeaponCapacity(vehicle, weaponIndex) end

---@param vehicle Vehicle
---@param seat number
---@return number
function GetVehicleWeaponReloadTime(vehicle, seat) end

---@param vehicle Vehicle
---@param weaponIndex number
---@return number
function GetVehicleWeaponRestrictedAmmo(vehicle, weaponIndex) end

---@param vehicle Vehicle
---@param wheelIndex number
---@return number
function GetVehicleWheelBrakePressure(vehicle, wheelIndex) end

---@param vehicle Vehicle
---@param wheelIndex number
---@return number
function GetVehicleWheelFlags(vehicle, wheelIndex) end

---@param vehicle Vehicle
---@param wheelIndex number
---@return number
function GetVehicleWheelHealth(vehicle, wheelIndex) end

---@param vehicle Vehicle
---@param wheelIndex number
---@return boolean
function GetVehicleWheelIsPowered(vehicle, wheelIndex) end

---@param vehicle Vehicle
---@param wheelIndex number
---@return number
function GetVehicleWheelPower(vehicle, wheelIndex) end

---@param vehicle Vehicle
---@param wheelIndex number
---@return number
function GetVehicleWheelRimColliderSize(vehicle, wheelIndex) end

---@param vehicle Vehicle
---@param wheelIndex number
---@return number
function GetVehicleWheelRotationSpeed(vehicle, wheelIndex) end

---@param vehicle Vehicle
---@return number
function GetVehicleWheelSize(vehicle) end

---@param vehicle Vehicle
---@param wheelIndex number
---@return number
function GetVehicleWheelSpeed(vehicle, wheelIndex) end

---@param vehicle Vehicle
---@param wheelIndex number
---@return number
function GetVehicleWheelSteeringAngle(vehicle, wheelIndex) end

---@param vehicle Vehicle
---@param wheelIndex number
---@return number
function GetVehicleWheelSurfaceMaterial(vehicle, wheelIndex) end

---@param vehicle Vehicle
---@param wheelIndex number
---@return number
function GetVehicleWheelSuspensionCompression(vehicle, wheelIndex) end

---@param vehicle Vehicle
---@param wheelIndex number
---@return number
function GetVehicleWheelTireColliderSize(vehicle, wheelIndex) end

---@param vehicle Vehicle
---@param wheelIndex number
---@return number
function GetVehicleWheelTireColliderWidth(vehicle, wheelIndex) end

---@param vehicle Vehicle
---@param wheelIndex number
---@return number
function GetVehicleWheelTractionVectorLength(vehicle, wheelIndex) end

---@param vehicle Vehicle
---@return number
function GetVehicleWheelType(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleWheelWidth(vehicle) end

---@param vehicle Vehicle
---@param wheelIndex number
---@return number
function GetVehicleWheelXOffset(vehicle, wheelIndex) end

---@param vehicle Vehicle
---@param wheelIndex number
---@return number
function GetVehicleWheelXrot(vehicle, wheelIndex) end

---@param vehicle Vehicle
---@param wheelIndex number
---@return number
function GetVehicleWheelYRotation(vehicle, wheelIndex) end

---@param vehicle Vehicle
---@return number
function GetVehicleWheelieState(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleWindowTint(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleXenonLightsColor(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleXenonLightsColour(vehicle) end

---@param vehicle Vehicle
---@return boolean
---@return number
---@return number
---@return number
function GetVehicleXenonLightsCustomColor(vehicle) end

---@return number
function GetVehicleXmasSnowFactor() end

---@param name string
---@return number
function GetVisualSettingFloat(name) end

---@return number
function GetWantedLevelParoleDuration() end

---@param player Player
---@return number
function GetWantedLevelRadius(player) end

---@param wantedLevel number
---@return number
function GetWantedLevelThreshold(wantedLevel) end

---@return number
function GetWarningMessageTitleHash() end

---@param x number
---@param y number
---@param z number
---@param height? number
---@return boolean
---@return number
function GetWaterHeight(x, y, z, height) end

---@param x number
---@param y number
---@param z number
---@param height? number
---@return boolean
---@return number
function GetWaterHeightNoWaves(x, y, z, height) end

---@param waterQuad number
---@return boolean
---@return number
---@return number
---@return number
---@return number
function GetWaterQuadAlpha(waterQuad) end

---@param x number
---@param y number
---@return number
function GetWaterQuadAtCoords(x, y) end

---@param x number
---@param y number
---@param z number
---@return number
function GetWaterQuadAtCoords_3d(x, y, z) end

---@param waterQuad number
---@return boolean
---@return number
---@return number
---@return number
---@return number
function GetWaterQuadBounds(waterQuad) end

---@return number
function GetWaterQuadCount() end

---@param waterQuad number
---@param hasLimitedDepth? number
---@return boolean
---@return number
function GetWaterQuadHasLimitedDepth(waterQuad, hasLimitedDepth) end

---@param waterQuad number
---@param isInvisible? number
---@return boolean
---@return number
function GetWaterQuadIsInvisible(waterQuad, isInvisible) end

---@param waterQuad number
---@param waterQuadLevel? number
---@return boolean
---@return number
function GetWaterQuadLevel(waterQuad, waterQuadLevel) end

---@param waterQuad number
---@param noStencil? number
---@return boolean
---@return number
function GetWaterQuadNoStencil(waterQuad, noStencil) end

---@param waterQuad number
---@param waterType? number
---@return boolean
---@return number
function GetWaterQuadType(waterQuad, waterType) end

---@param waveQuad number
---@param waveQuadAmplitude? number
---@return boolean
---@return number
function GetWaveQuadAmplitude(waveQuad, waveQuadAmplitude) end

---@param x number
---@param y number
---@return number
function GetWaveQuadAtCoords(x, y) end

---@param waveQuad number
---@return boolean
---@return number
---@return number
---@return number
---@return number
function GetWaveQuadBounds(waveQuad) end

---@return number
function GetWaveQuadCount() end

---@param waveQuad number
---@return boolean
---@return number
---@return number
function GetWaveQuadDirection(waveQuad) end

---@return number
function GetWavesIntensity() end

---@return number
function GetWaypointBlipEnumId() end

---@param p0 string
---@param p1 number
---@return number
function GetWaypointDistanceAlongRoute(p0, p1) end

---@param weaponHash string|Hash
---@return number
function GetWeaponAccuracySpread(weaponHash) end

---@param ped Ped
---@return number
function GetWeaponAnimationOverride(ped) end

---@param weaponHash string|Hash
---@return number
function GetWeaponClipSize(weaponHash) end

---@param componentHash string|Hash
---@return number
function GetWeaponComponentAccuracyModifier(componentHash) end

---@param componentHash string|Hash
---@return number
function GetWeaponComponentCameraHash(componentHash) end

---@param componentHash string|Hash
---@return number
function GetWeaponComponentClipSize(componentHash) end

---@param componentHash string|Hash
---@return number
function GetWeaponComponentDamageModifier(componentHash) end

---@param componentHash string|Hash
---@param outData? number
---@return boolean
---@return number
function GetWeaponComponentHudStats(componentHash, outData) end

---@param componentHash string|Hash
---@return number
function GetWeaponComponentRangeDamageModifier(componentHash) end

---@param componentHash string|Hash
---@return number
function GetWeaponComponentRangeModifier(componentHash) end

---@param componentHash string|Hash
---@return number
function GetWeaponComponentReticuleHash(componentHash) end

---@param componentHash string|Hash
---@return number
function GetWeaponComponentTypeModel(componentHash) end

---@param componentHash string|Hash
---@return number
function GetWeaponComponentVariantExtraComponentCount(componentHash) end

---@param componentHash string|Hash
---@param extraComponentIndex number
---@return number
function GetWeaponComponentVariantExtraComponentModel(componentHash, extraComponentIndex) end

---@param weaponHash string|Hash
---@param componentHash string|Hash
---@return number
function GetWeaponDamage(weaponHash, componentHash) end

---@param weaponHash string|Hash
---@return number
function GetWeaponDamageModifier(weaponHash) end

---@param weaponHash string|Hash
---@return number
function GetWeaponDamageType(weaponHash) end

---@param pickupHash string|Hash
---@return number
function GetWeaponHashFromPickup(pickupHash) end

---@param weaponHash string|Hash
---@param outData? number
---@return boolean
---@return number
function GetWeaponHudStats(weaponHash, outData) end

---@param ped Ped
---@param p1 boolean
---@return number
function GetWeaponObjectFromPed(ped, p1) end

---@param weaponObject number
---@param camoComponentHash string|Hash
---@return number
function GetWeaponObjectLiveryColor(weaponObject, camoComponentHash) end

---@param weapon number
---@return number
function GetWeaponObjectTintIndex(weapon) end

---@param weaponHash string|Hash
---@return number
function GetWeaponRecoilShakeAmplitude(weaponHash) end

---@param weaponHash string|Hash
---@return number
function GetWeaponTimeBetweenShots(weaponHash) end

---@param weaponHash string|Hash
---@return number
function GetWeaponTintCount(weaponHash) end

---@param pickupHash string|Hash
---@return number
function GetWeaponTypeFromPickupType(pickupHash) end

---@param weaponHash string|Hash
---@return number
function GetWeapontypeGroup(weaponHash) end

---@param weaponHash string|Hash
---@return number
function GetWeapontypeModel(weaponHash) end

---@param weaponHash string|Hash
---@return number
function GetWeapontypeSlot(weaponHash) end

---@return number
---@return number
---@return number
function GetWeatherTypeTransition() end

---@return vector3
function GetWindDirection() end

---@return number
function GetWindSpeed() end

---@param screenX number
---@param screenY number
---@return vector3
---@return vector3
function GetWorldCoordFromScreenCoord(screenX, screenY) end

---@param entity Entity
---@param boneIndex number
---@return vector3
function GetWorldPositionOfEntityBone(entity, boneIndex) end

---@param entity Entity
---@param boneIndex number
---@return vector3
function GetWorldPositionOfEntityBone_2(entity, boneIndex) end

---@param entity Entity
---@param boneIndex number
---@return vector3
function GetWorldRotationOfEntityBone(entity, boneIndex) end

---@param x number
---@param y number
---@param z number
---@return number
function GetZoneAtCoords(x, y, z) end

---@param zoneName string
---@return number
function GetZoneFromNameId(zoneName) end

---@param zoneId number
---@return number
function GetZonePopschedule(zoneId) end

---@param zoneId number
---@return number
function GetZoneScumminess(zoneId) end

---@param worldX number
---@param worldY number
---@param worldZ number
---@return boolean
---@return number
---@return number
function Get_2dCoordFrom_3dCoord(worldX, worldY, worldZ) end
