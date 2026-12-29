---@meta

---@param vehicle Vehicle
---@return boolean
function GetVehicleCanActivateParachute(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleCauseOfDestruction(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleCheatPowerIncrease(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleClass(vehicle) end

---@param vehicleClass number
---@return number
function GetVehicleClassEstimatedMaxSpeed(vehicleClass) end

---@param modelHash string|Hash
---@return number
function GetVehicleClassFromName(modelHash) end

---@param vehicleClass number
---@return number
function GetVehicleClassMaxAcceleration(vehicleClass) end

---@param vehicleClass number
---@return number
function GetVehicleClassMaxAgility(vehicleClass) end

---@param vehicleClass number
---@return number
function GetVehicleClassMaxBraking(vehicleClass) end

---@param vehicleClass number
---@return number
function GetVehicleClassMaxSpeed(vehicleClass) end

---@param vehicleClass number
---@return number
function GetVehicleClassMaxTraction(vehicleClass) end

---@param vehicle Vehicle
---@return number
function GetVehicleClutch(vehicle) end

---@param vehicle Vehicle
---@return number
---@return number
---@return number
function GetVehicleColor(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleColourCombination(vehicle) end

---@param vehicle Vehicle
---@return number
---@return number
function GetVehicleColours(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleColoursWhichCanBeSet(vehicle) end

---@param aircraft number
---@return number
function GetVehicleCountermeasureCount(aircraft) end

---@param vehicle Vehicle
---@param p1 number
---@return number
function GetVehicleCrewEmblemRequestState(vehicle, p1) end

---@param vehicle Vehicle
---@return number
function GetVehicleCurrentAcceleration(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleCurrentGear(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleCurrentRpm(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleCurrentSlipstreamDraft(vehicle) end

---@param vehicle Vehicle
---@return number
---@return number
---@return number
function GetVehicleCustomPrimaryColour(vehicle) end

---@param vehicle Vehicle
---@return number
---@return number
---@return number
function GetVehicleCustomSecondaryColour(vehicle) end

---@return number
function GetVehicleDashboardBoost() end

---@param vehicle Vehicle
---@param color? number
---@return number
function GetVehicleDashboardColor(vehicle, color) end

---@param vehicle Vehicle
---@param color? number
---@return number
function GetVehicleDashboardColour(vehicle, color) end

---@return number
function GetVehicleDashboardCurrentGear() end

---@return number
function GetVehicleDashboardFuel() end

---@return number
function GetVehicleDashboardLights() end

---@return number
function GetVehicleDashboardOilPressure() end

---@return number
function GetVehicleDashboardOilTemp() end

---@return number
function GetVehicleDashboardRpm() end

---@param vehicle Vehicle
---@return number
function GetVehicleDashboardSpeed(vehicle) end

---@return number
function GetVehicleDashboardTemp() end

---@return number
function GetVehicleDashboardVacuum() end

---@return number
function GetVehicleDashboardWaterTemp() end

---@param vehicle Vehicle
---@return number
function GetVehicleDefaultHorn(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleDefaultHornIgnoreMods(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleDefaultHornVariation(vehicle) end

---@param vehicle Vehicle
---@param offsetX number
---@param offsetY number
---@param offsetZ number
---@return vector3
function GetVehicleDeformationAtPos(vehicle, offsetX, offsetY, offsetZ) end

---@param vehicle Vehicle
---@param height number
function GetVehicleDeformationGetTree(vehicle, height) end

---@return number
function GetVehicleDensityMultiplier() end

---@param vehicle Vehicle
---@return number
function GetVehicleDirtLevel(vehicle) end

---@param vehicle Vehicle
---@param doorIndex number
---@return number
function GetVehicleDoorAngleRatio(vehicle, doorIndex) end

---@param vehicle Vehicle
---@param doorIndex number
---@return number
function GetVehicleDoorDestroyType(vehicle, doorIndex) end

---@param vehicle Vehicle
---@return number
function GetVehicleDoorLockStatus(vehicle) end

---@param vehicle Vehicle
---@param doorIndex number
---@return number
function GetVehicleDoorStatus(vehicle, doorIndex) end

---@overload fun(vehicle: Vehicle): number
---@param vehicle Vehicle
---@param player Player
---@return boolean
function GetVehicleDoorsLockedForPlayer(vehicle, player) end

---@param vehicle Vehicle
---@return number
function GetVehicleDrawnWheelAngleMult(vehicle) end

---@param vehicleModel string|Hash
---@return number
function GetVehicleDrivetrainType(vehicleModel) end

---@param vehicle Vehicle
---@return number
function GetVehicleEngineHealth(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleEngineTemperature(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleEnveffScale(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleEstimatedMaxSpeed(vehicle) end

---@param vehicle Vehicle
---@return number
---@return number
function GetVehicleExtraColours(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleFlightNozzlePosition(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleFuelLevel(vehicle) end

---@param vehicle Vehicle
---@param gear number
---@return number
function GetVehicleGearRatio(vehicle, gear) end

---@param vehicle Vehicle
---@return number
function GetVehicleGravityAmount(vehicle) end

---@param vehicle Vehicle
---@return boolean
function GetVehicleHandbrake(vehicle) end

---@param vehicle Vehicle
---@param class_ string
---@param fieldName string
---@return number
function GetVehicleHandlingFloat(vehicle, class_, fieldName) end

---@param vehicle Vehicle
---@param class_ string
---@param fieldName string
---@return number
function GetVehicleHandlingInt(vehicle, class_, fieldName) end

---@param vehicle Vehicle
---@param class_ string
---@param fieldName string
---@return vector3
function GetVehicleHandlingVector(vehicle, class_, fieldName) end

---@param vehicle Vehicle
---@param flagIndex number
---@return boolean
function GetVehicleHasFlag(vehicle, flagIndex) end

---@param vehicle Vehicle
---@return boolean
function GetVehicleHasKers(vehicle) end

---@param vehicle Vehicle
---@return boolean
function GetVehicleHasLandingGear(vehicle) end

---@param vehicle Vehicle
---@return boolean
function GetVehicleHasParachute(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleHeadlightsColour(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleHealthPercentage(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleHighGear(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleHomingLockonState(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleHornHash(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleHornSoundIndex(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleHornType(vehicle) end

---@param aircraft number
---@return number
function GetVehicleHoverModePercentage(aircraft) end

---@param entity Entity
---@return number
function GetVehicleIndexFromEntityIndex(entity) end

---@param vehicle Vehicle
---@return number
function GetVehicleIndicatorLights(vehicle) end

---@param vehicle Vehicle
---@param doorIndex number
---@return number
function GetVehicleIndividualDoorLockStatus(vehicle, doorIndex) end

---@param vehicle Vehicle
---@param color? number
---@return number
function GetVehicleInteriorColor(vehicle, color) end

---@param vehicle Vehicle
---@param color? number
---@return number
function GetVehicleInteriorColour(vehicle, color) end

---@param vehicle Vehicle
---@return boolean
function GetVehicleIsMercenary(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleLandingGear(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleLayoutHash(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleLightMultiplier(vehicle) end

---@param vehicle Vehicle
---@return boolean
---@return boolean
---@return boolean
function GetVehicleLightsState(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleLivery(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleLiveryCount(vehicle) end

---@overload fun(vehicle: Vehicle): number
---@param vehicle Vehicle
---@param entity? Entity
---@return boolean
---@return number
function GetVehicleLockOnTarget(vehicle, entity) end

---@param vehicle Vehicle
---@return number
function GetVehicleMaxBraking(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleMaxNumberOfPassengers(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleMaxSpeed(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleMaxTraction(vehicle) end

---@param vehicle Vehicle
---@param modType number
---@return number
function GetVehicleMod(vehicle, modType) end

---@param vehicle Vehicle
---@return number
---@return number
---@return number
function GetVehicleModColor_1(vehicle) end

---@param vehicle Vehicle
---@param p1 boolean
---@return string
function GetVehicleModColor_1Name(vehicle, p1) end

---@param vehicle Vehicle
---@return number
---@return number
function GetVehicleModColor_2(vehicle) end

---@param vehicle Vehicle
---@return string
function GetVehicleModColor_2Name(vehicle) end

---@param vehicle Vehicle
---@param modType number
---@param modIndex number
---@return number
function GetVehicleModData(vehicle, modType, modIndex) end

---@param vehicle Vehicle
---@param modType number
---@param modIndex number
---@return number
function GetVehicleModIdentifierHash(vehicle, modType, modIndex) end

---@param vehicle Vehicle
---@return number
function GetVehicleModKit(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleModKitType(vehicle) end

---@param vehicle Vehicle
---@param modType number
---@param modIndex number
---@return number
function GetVehicleModModifierValue(vehicle, modType, modIndex) end

---@param vehicle Vehicle
---@param modType number
---@return boolean
function GetVehicleModVariation(vehicle, modType) end

---@param modelHash string|Hash
---@return number
function GetVehicleModelAcceleration(modelHash) end

---@param modelHash string|Hash
---@return number
function GetVehicleModelDownForce(modelHash) end

---@param modelHash string|Hash
---@return number
function GetVehicleModelEstimatedAgility(modelHash) end

---@param modelHash string|Hash
---@return number
function GetVehicleModelEstimatedMaxSpeed(modelHash) end

---@param modelHash string|Hash
---@return number
function GetVehicleModelHandBrake(modelHash) end

---@param modelHash string|Hash
---@return number
function GetVehicleModelMaxBraking(modelHash) end

---@param modelHash string|Hash
---@return number
function GetVehicleModelMaxBrakingMaxMods(modelHash) end

---@param modelHash string|Hash
---@return number
function GetVehicleModelMaxKnots(modelHash) end

---@param modelHash string|Hash
---@return number
function GetVehicleModelMaxNumberOfPassengers(modelHash) end

---@param modelHash string|Hash
---@return number
function GetVehicleModelMaxSpeed(modelHash) end

---@param modelHash string|Hash
---@return number
function GetVehicleModelMaxTraction(modelHash) end

---@param vehicleModel string|Hash
---@return number
function GetVehicleModelMonetaryValue(vehicleModel) end

---@param modelHash string|Hash
---@return number
function GetVehicleModelMoveResistance(modelHash) end

---@param modelHash string|Hash
---@return number
function GetVehicleModelNumberOfSeats(modelHash) end

---@param vehicleModel string|Hash
---@return number
function GetVehicleModelValue(vehicleModel) end

---@param vehicle Vehicle
---@return number
---@return number
---@return number
function GetVehicleNeonColour(vehicle) end

---@param vehicle Vehicle
---@param neonIndex number
---@return boolean
function GetVehicleNeonEnabled(vehicle, neonIndex) end

---@param vehicle Vehicle
---@return number
---@return number
---@return number
function GetVehicleNeonLightsColour(vehicle) end

---@param vehicle Vehicle
---@return number
function GetVehicleNextGear(vehicle) end

---@param nodeID number
---@return boolean
function GetVehicleNodeIsGpsAllowed(nodeID) end

---@param nodeID number
---@return boolean
function GetVehicleNodeIsSwitchedOff(nodeID) end

---@param nodeId number
---@return vector3
function GetVehicleNodePosition(nodeId) end

---@param x number
---@param y number
---@param z number
---@return boolean
---@return number
---@return number
function GetVehicleNodeProperties(x, y, z) end

---@param vehicle Vehicle
---@return number
function GetVehicleNumberOfBrokenBones(vehicle) end
