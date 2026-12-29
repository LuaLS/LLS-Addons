---@meta

---@param vehicle Vehicle
---@param color number
function SetVehicleDashboardColor(vehicle, color) end

---@param vehicle Vehicle
---@param color number
function SetVehicleDashboardColour(vehicle, color) end

---@param vehicle Vehicle
function SetVehicleDeformationFixed(vehicle) end

---@param multiplier number
function SetVehicleDensityMultiplierThisFrame(multiplier) end

---@param vehicle Vehicle
---@param dirtLevel number
function SetVehicleDirtLevel(vehicle, dirtLevel) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleDisableTowing(vehicle, toggle) end

---@param vehicle Vehicle
---@param doorIndex number
---@param isBreakable boolean
function SetVehicleDoorBreakable(vehicle, doorIndex, isBreakable) end

---@param vehicle Vehicle
---@param doorIndex number
---@param deleteDoor boolean
function SetVehicleDoorBroken(vehicle, doorIndex, deleteDoor) end

---@param vehicle Vehicle
---@param doorIndex number
---@param isBreakable boolean
function SetVehicleDoorCanBreak(vehicle, doorIndex, isBreakable) end

---@param vehicle Vehicle
---@param doorIndex number
---@param speed number
---@param angle number
function SetVehicleDoorControl(vehicle, doorIndex, speed, angle) end

---@param vehicle Vehicle
---@param doorIndex number
---@param doorLockStatus number
function SetVehicleDoorDestroyType(vehicle, doorIndex, doorLockStatus) end

---@param vehicle Vehicle
---@param doorIndex number
---@param forceClose boolean
---@param lock boolean
---@param p4 boolean
function SetVehicleDoorLatched(vehicle, doorIndex, forceClose, lock, p4) end

---@param vehicle Vehicle
---@param doorIndex number
---@param loose boolean
---@param openInstantly boolean
function SetVehicleDoorOpen(vehicle, doorIndex, loose, openInstantly) end

---@param vehicle Vehicle
---@param doorIndex number
---@param closeInstantly boolean
function SetVehicleDoorShut(vehicle, doorIndex, closeInstantly) end

---@param vehicle Vehicle
---@param doorLockStatus number
function SetVehicleDoorsLocked(vehicle, doorLockStatus) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleDoorsLockedForAllPlayers(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleDoorsLockedForNonScriptPlayers(vehicle, toggle) end

---@param vehicle Vehicle
---@param player Player
---@param toggle boolean
function SetVehicleDoorsLockedForPlayer(vehicle, player, toggle) end

---@param vehicle Vehicle
---@param team number
---@param toggle boolean
function SetVehicleDoorsLockedForTeam(vehicle, team, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleDoorsLockedForUnk(vehicle, toggle) end

---@param vehicle Vehicle
---@param closeInstantly boolean
function SetVehicleDoorsShut(vehicle, closeInstantly) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleDropsMoneyWhenBlownUp(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleEngineCanDegrade(vehicle, toggle) end

---@param vehicle Vehicle
---@param health number
function SetVehicleEngineHealth(vehicle, health) end

---@param vehicle Vehicle
---@param value boolean
---@param instantly boolean
---@param disableAutoStart boolean
function SetVehicleEngineOn(vehicle, value, instantly, disableAutoStart) end

---@param vehicle Vehicle
---@param percentChange number
function SetVehicleEnginePowerMultiplier(vehicle, percentChange) end

---@param vehicle Vehicle
---@param temperature number
function SetVehicleEngineTemperature(vehicle, temperature) end

---@param vehicle Vehicle
---@param value number
function SetVehicleEngineTorqueMultiplier(vehicle, value) end

---@param vehicle Vehicle
---@param fade number
function SetVehicleEnveffScale(vehicle, fade) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleExclusiveDriver(vehicle, toggle) end

---@param vehicle Vehicle
---@param ped Ped
---@param index number
function SetVehicleExclusiveDriver_2(vehicle, ped, index) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleExplodesOnHighExplosionDamage(vehicle, toggle) end

---@param vehicle Vehicle
---@param scale number
---@return number
function SetVehicleExplosiveDamageScale(vehicle, scale) end

---@param vehicle Vehicle
---@param range number
function SetVehicleExtendedRemovalRange(vehicle, range) end

---@param vehicle Vehicle
---@param extraId number
---@param disable boolean
function SetVehicleExtra(vehicle, extraId, disable) end

---@param vehicle Vehicle
---@param pearlescentColor number
---@param wheelColor number
function SetVehicleExtraColours(vehicle, pearlescentColor, wheelColor) end

---@param vehicle Vehicle
function SetVehicleFixed(vehicle) end

---@param vehicle Vehicle
---@param flagIndex number
---@param value boolean
---@return boolean
function SetVehicleFlag(vehicle, flagIndex, value) end

---@param vehicle Vehicle
---@param angleRatio number
function SetVehicleFlightNozzlePosition(vehicle, angleRatio) end

---@param vehicle Vehicle
---@param angle number
function SetVehicleFlightNozzlePositionImmediate(vehicle, angle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleForceAfterburner(vehicle, toggle) end

---@param vehicle Vehicle
---@param speed number
function SetVehicleForwardSpeed(vehicle, speed) end

---@param vehicle Vehicle
---@param friction number
function SetVehicleFrictionOverride(vehicle, friction) end

---@param vehicle Vehicle
---@param level number
function SetVehicleFuelLevel(vehicle, level) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleFullbeam(vehicle, toggle) end

---@param vehicle Vehicle
---@param gear number
---@param ratio number
function SetVehicleGearRatio(vehicle, gear, ratio) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleGeneratesEngineShockingEvents(vehicle, toggle) end

---@param x number
---@param y number
---@param z number
---@param radius number
function SetVehicleGeneratorAreaOfInterest(x, y, z, radius) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleGravity(vehicle, toggle) end

---@param vehicle Vehicle
---@param gravity number
function SetVehicleGravityAmount(vehicle, gravity) end

---@param vehicle Vehicle
---@param distance number
---@param duration number
---@param bControlVerticalVelocity boolean
function SetVehicleHalt(vehicle, distance, duration, bControlVerticalVelocity) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleHandbrake(vehicle, toggle) end

---@param vehicle Vehicle
---@param class_ string
---@param fieldName string
---@param value number
function SetVehicleHandlingField(vehicle, class_, fieldName, value) end

---@param vehicle Vehicle
---@param class_ string
---@param fieldName string
---@param value number
function SetVehicleHandlingFloat(vehicle, class_, fieldName, value) end

---@param vehicle Vehicle
---@param hash string|Hash
function SetVehicleHandlingHashForAi(vehicle, hash) end

---@param vehicle Vehicle
---@param class_ string
---@param fieldName string
---@param value number
function SetVehicleHandlingInt(vehicle, class_, fieldName, value) end

---@param vehicle Vehicle
---@param class_ string
---@param fieldName string
function SetVehicleHandlingVector(vehicle, class_, fieldName) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleHasBeenDrivenFlag(vehicle, toggle) end

---@param vehicle Vehicle
---@param owned boolean
function SetVehicleHasBeenOwnedByPlayer(vehicle, owned) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleHasMutedSirens(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleHasStrongAxles(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleHasUnbreakableLights(vehicle, toggle) end

---@param vehicle Vehicle
---@param flag number
function SetVehicleHeadlightShadows(vehicle, flag) end

---@param vehicle Vehicle
---@param color number
function SetVehicleHeadlightsColour(vehicle, color) end

---@param vehicle Vehicle
---@param gear number
function SetVehicleHighGear(vehicle, gear) end

---@param vehicle Vehicle
---@param value number
function SetVehicleHornVariation(vehicle, value) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleHoverTransformActive(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleHoverTransformEnabled(vehicle, toggle) end

---@param vehicle Vehicle
---@param state number
function SetVehicleHoverTransformPercentage(vehicle, state) end

---@param vehicle Vehicle
---@param ratio number
function SetVehicleHoverTransformRatio(vehicle, ratio) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleHudSpecialAbilityBarActive(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleInactiveDuringPlayback(vehicle, toggle) end

---@param vehicle Vehicle
---@param turnSignal number
---@param toggle boolean
function SetVehicleIndicatorLights(vehicle, turnSignal, toggle) end

---@param vehicle Vehicle
---@param doorIndex number
---@param doorLockStatus number
function SetVehicleIndividualDoorsLocked(vehicle, doorIndex, doorLockStatus) end

---@param vehicle Vehicle
---@param influenceWantedLevel boolean
function SetVehicleInfluencesWantedLevel(vehicle, influenceWantedLevel) end

---@param vehicle Vehicle
---@param color number
function SetVehicleInteriorColor(vehicle, color) end

---@param vehicle Vehicle
---@param color number
function SetVehicleInteriorColour(vehicle, color) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleInteriorlight(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleIsConsideredByPlayer(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleIsRacing(vehicle, toggle) end

---@param vehicle Vehicle
---@param isStolen boolean
function SetVehicleIsStolen(vehicle, isStolen) end

---@param vehicle Vehicle
---@param state boolean
function SetVehicleIsWanted(vehicle, state) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleJetEngineOn(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleKeepEngineOnWhenAbandoned(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleKersAllowed(vehicle, toggle) end

---@param vehicle Vehicle
---@param state number
function SetVehicleLandingGear(vehicle, state) end

---@param vehicle Vehicle
---@param multiplier number
function SetVehicleLightMultiplier(vehicle, multiplier) end

---@param vehicle Vehicle
---@param state number
function SetVehicleLights(vehicle, state) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleLightsCanBeVisiblyDamaged(vehicle, toggle) end

---@param vehicle Vehicle
---@param flag number
function SetVehicleLightsMode(vehicle, flag) end

---@param vehicle Vehicle
---@param livery number
function SetVehicleLivery(vehicle, livery) end

---@param vehicle Vehicle
---@param multiplier number
function SetVehicleLodMultiplier(vehicle, multiplier) end

---@param vehicle Vehicle
---@param speed number
function SetVehicleMaxSpeed(vehicle, speed) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleMaxStrTrap(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleMissileWarningEnabled(vehicle, toggle) end

---@param vehicle Vehicle
---@param modType number
---@param modIndex number
---@param customTires boolean
function SetVehicleMod(vehicle, modType, modIndex, customTires) end

---@param vehicle Vehicle
---@param paintType number
---@param color number
---@param pearlescentColor number
function SetVehicleModColor_1(vehicle, paintType, color, pearlescentColor) end

---@param vehicle Vehicle
---@param paintType number
---@param color number
function SetVehicleModColor_2(vehicle, paintType, color) end

---@param vehicle Vehicle
---@param modKit number
function SetVehicleModKit(vehicle, modKit) end

---@param model string|Hash
---@param suppressed boolean
function SetVehicleModelIsSuppressed(model, suppressed) end

---@param vehicle Vehicle
---@param name string
function SetVehicleNameDebug(vehicle, name) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleNeedsToBeHotwired(vehicle, toggle) end

---@param vehicle Vehicle
---@param index number
---@param toggle boolean
function SetVehicleNeonLightEnabled(vehicle, index, toggle) end

---@param vehicle Vehicle
---@param color number
function SetVehicleNeonLightsColor_2(vehicle, color) end

---@param vehicle Vehicle
---@param r number
---@param g number
---@param b number
function SetVehicleNeonLightsColour(vehicle, r, g, b) end

---@param vehicle Vehicle
---@param nextGear number
function SetVehicleNextGear(vehicle, nextGear) end

---@param vehicle Vehicle
---@param override boolean
function SetVehicleNitroEnabled(vehicle, override) end

---@param range number
function SetVehicleNitroPtfxRange(range) end

---@param vehicle Vehicle
---@param plateText string
function SetVehicleNumberPlateText(vehicle, plateText) end

---@param vehicle Vehicle
---@param plateIndex number
function SetVehicleNumberPlateTextIndex(vehicle, plateIndex) end

---@param vehicle Vehicle
---@param level number
function SetVehicleOilLevel(vehicle, level) end

---@param vehicle Vehicle
---@return boolean
function SetVehicleOnGroundProperly(vehicle) end

---@param vehicle Vehicle
---@param killDriver boolean
---@param explodeOnImpact boolean
function SetVehicleOutOfControl(vehicle, killDriver, explodeOnImpact) end

---@param vehicle Vehicle
---@param fade number
function SetVehiclePaintFade(vehicle, fade) end

---@param vehicle Vehicle
---@param active boolean
function SetVehicleParachuteActive(vehicle, active) end

---@param vehicle Vehicle
---@param modelHash string|Hash
function SetVehicleParachuteModel(vehicle, modelHash) end

---@param vehicle Vehicle
---@param textureVariation number
function SetVehicleParachuteTextureVariatiion(vehicle, textureVariation) end

---@param vehicle Vehicle
---@param textureVariation number
function SetVehicleParachuteTextureVariation(vehicle, textureVariation) end

---@param vehicle Vehicle
---@param health number
function SetVehiclePetrolTankHealth(vehicle, health) end

---@param vehicle Vehicle
---@param value number
function SetVehiclePitchBias(vehicle, value) end

---@param p0 number
function SetVehiclePopulationBudget(p0) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleProvidesCover(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleRadioEnabled(vehicle, toggle) end

---@param vehicle Vehicle
---@param loud boolean
function SetVehicleRadioLoud(vehicle, loud) end

---@param vehicle Vehicle
---@param p1 number
function SetVehicleRampLaunchModifier(vehicle, p1) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleRampSidewaysLaunchMotion(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleRampUpwardsLaunchMotion(vehicle, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function SetVehicleReceivesRampDamage(vehicle, toggle) end
