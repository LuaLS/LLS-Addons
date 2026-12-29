---@meta

---@param padIndex number
---@param control number
---@return boolean
function IsDisabledControlJustPressed(padIndex, control) end

---@param padIndex number
---@param control number
---@return boolean
function IsDisabledControlJustReleased(padIndex, control) end

---@param padIndex number
---@param control number
---@return boolean
function IsDisabledControlPressed(padIndex, control) end

---@param padIndex number
---@param control number
---@return boolean
function IsDisabledControlReleased(padIndex, control) end

---@param rawKeyIndex number
---@return boolean
function IsDisabledRawKeyDown(rawKeyIndex) end

---@param rawKeyIndex number
---@return boolean
function IsDisabledRawKeyPressed(rawKeyIndex) end

---@param rawKeyIndex number
---@return boolean
function IsDisabledRawKeyReleased(rawKeyIndex) end

---@param rawKeyIndex number
---@return boolean
function IsDisabledRawKeyUp(rawKeyIndex) end

---@param itemHash string|Hash
---@return boolean
function IsDlcDataEmpty(itemHash) end

---@param dlcHash string|Hash
---@return boolean
function IsDlcPresent(dlcHash) end

---@param hash string|Hash
---@return boolean
function IsDlcVehicleMod(hash) end

---@param doorHash string|Hash
---@return boolean
function IsDoorClosed(doorHash) end

---@param doorHash string|Hash
---@return boolean
function IsDoorRegisteredWithSystem(doorHash) end

---@param ped Ped
---@return boolean
function IsDrivebyTaskUnderneathDrivingTask(ped) end

---@param duiObject number
---@return boolean
function IsDuiAvailable(duiObject) end

---@return boolean
function IsDuplicityVersion() end

---@return boolean
function IsDurangoVersion() end

---@param entity Entity
---@return boolean
function IsEntityAGhost(entity) end

---@param entity Entity
---@return boolean
function IsEntityAMissionEntity(entity) end

---@param entity Entity
---@return boolean
function IsEntityAPed(entity) end

---@param entity Entity
---@return boolean
function IsEntityAVehicle(entity) end

---@param entity Entity
---@return boolean
function IsEntityAnObject(entity) end

---@param entity Entity
---@param xPos number
---@param yPos number
---@param zPos number
---@param xSize number
---@param ySize number
---@param zSize number
---@param highlightArea boolean
---@param do3dCheck boolean
---@param transportMode number
---@return boolean
function IsEntityAtCoord(entity, xPos, yPos, zPos, xSize, ySize, zSize, highlightArea, do3dCheck, transportMode) end

---@param entity Entity
---@param target number
---@param xSize number
---@param ySize number
---@param zSize number
---@param highlightArea boolean
---@param do3dCheck boolean
---@param transportMode number
---@return boolean
function IsEntityAtEntity(entity, target, xSize, ySize, zSize, highlightArea, do3dCheck, transportMode) end

---@param entity Entity
---@return boolean
function IsEntityAttached(entity) end

---@param entity Entity
---@return boolean
function IsEntityAttachedToAnyObject(entity) end

---@param entity Entity
---@return boolean
function IsEntityAttachedToAnyPed(entity) end

---@param entity Entity
---@return boolean
function IsEntityAttachedToAnyVehicle(entity) end

---@param _from number
---@param to number
---@return boolean
function IsEntityAttachedToEntity(_from, to) end

---@param vehicle Vehicle
---@param entity Entity
---@return boolean
function IsEntityAttachedToHandlerFrame(vehicle, entity) end

---@param entity Entity
---@return boolean
function IsEntityDead(entity) end

---@param entity Entity
---@return boolean
function IsEntityFocus(entity) end

---@param entity Entity
---@return boolean
function IsEntityGhostedToLocalPlayer(entity) end

---@param entity Entity
---@return boolean
function IsEntityInAir(entity) end

---@param entity Entity
---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param width number
---@param debug boolean
---@param includez boolean
---@param p10 number
---@return boolean
function IsEntityInAngledArea(entity, x1, y1, z1, x2, y2, z2, width, debug, includez, p10) end

---@param entity Entity
---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param p7 boolean
---@param p8 boolean
---@param p9 number
---@return boolean
function IsEntityInArea(entity, x1, y1, z1, x2, y2, z2, p7, p8, p9) end

---@param entity Entity
---@return boolean
function IsEntityInWater(entity) end

---@param entity Entity
---@param zone string
---@return boolean
function IsEntityInZone(entity, zone) end

---@param entity Entity
---@return boolean
function IsEntityOccluded(entity) end

---@param entity Entity
---@return boolean
function IsEntityOnFire(entity) end

---@param entity Entity
---@return boolean
function IsEntityOnScreen(entity) end

---@param entity Entity
---@param animDict string
---@param animName string
---@param taskFlag number
---@return boolean
function IsEntityPlayingAnim(entity, animDict, animName, taskFlag) end

---@param entity Entity
---@return boolean
function IsEntityPositionFrozen(entity) end

---@param entity Entity
---@return boolean
function IsEntityStatic(entity) end

---@param entity Entity
---@param targetEntity number
---@return boolean
function IsEntityTouchingEntity(entity, targetEntity) end

---@param entity Entity
---@param modelHash string|Hash
---@return boolean
function IsEntityTouchingModel(entity, modelHash) end

---@param entity Entity
---@param angle number
---@return boolean
function IsEntityUpright(entity, angle) end

---@param entity Entity
---@return boolean
function IsEntityUpsidedown(entity) end

---@param entity Entity
---@return boolean
function IsEntityVisible(entity) end

---@param entity Entity
---@return boolean
function IsEntityVisibleToScript(entity) end

---@param entity Entity
---@return boolean
function IsEntityWaitingForWorldCollision(entity) end

---@param ped Ped
---@param vehicle Vehicle
---@param seatIndex number
---@param checkSide boolean
---@param leftSide boolean
---@return boolean
function IsEntryPointForSeatClear(ped, vehicle, seatIndex, checkSide, leftSide) end

---@param explosionType number
---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@return boolean
function IsExplosionActiveInArea(explosionType, x1, y1, z1, x2, y2, z2) end

---@param explosionType number
---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param width number
---@return boolean
function IsExplosionInAngledArea(explosionType, x1, y1, z1, x2, y2, z2, width) end

---@param explosionType number
---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@return boolean
function IsExplosionInArea(explosionType, x1, y1, z1, x2, y2, z2) end

---@param explosionType number
---@param x number
---@param y number
---@param z number
---@param radius number
---@return boolean
function IsExplosionInSphere(explosionType, x, y, z, radius) end

---@return boolean
function IsFirstPersonAimCamActive() end

---@param ped Ped
---@return boolean
function IsFlashLightOn(ped) end

---@param hudIndex number
---@return boolean
function IsFloatingHelpTextOnScreen(hudIndex) end

---@return boolean
function IsFollowPedCamActive() end

---@return boolean
function IsFollowVehicleCamActive() end

---@return boolean
function IsFrontendFading() end

---@return boolean
function IsFrontendReadyForControl() end

---@return boolean
function IsGameEnhancedVersion() end

---@return boolean
function IsGameInControlOfMusic() end

---@return boolean
function IsGameUsingMetricMeasurementSystem() end

---@return boolean
function IsGameplayCamLookingBehind() end

---@return boolean
function IsGameplayCamRendering() end

---@return boolean
function IsGameplayCamShaking() end

---@return boolean
function IsGameplayHintActive() end

---@param garageHash string|Hash
---@param p1 boolean
---@param p2 number
---@return boolean
function IsGarageEmpty(garageHash, p1, p2) end

---@param handler number
---@param container number
---@return boolean
function IsHandlerFrameAboveContainer(handler, container) end

---@param vehicle Vehicle
---@return boolean
function IsHeadlightLBroken(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsHeadlightRBroken(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsHeliLandingAreaBlocked(vehicle) end

---@param vehicle Vehicle
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
---@return boolean
function IsHeliPartBroken(vehicle, p1, p2, p3) end

---@param heli number
---@return boolean
function IsHeliTailBoomBreakable(heli) end

---@param heli number
---@return boolean
function IsHeliTailBoomBroken(heli) end

---@return boolean
function IsHelpMessageBeingDisplayed() end

---@return boolean
function IsHelpMessageFadingOut() end

---@return boolean
function IsHelpMessageOnScreen() end

---@param vehicle Vehicle
---@return boolean
function IsHornActive(vehicle) end

---@return boolean
function IsHoveringOverMissionCreatorBlip() end

---@param id number
---@return boolean
function IsHudComponentActive(id) end

---@return boolean
function IsHudHidden() end

---@return boolean
function IsHudPreferenceSwitchedOn() end

---@param p0 number
---@param p1 number
---@return boolean
function IsInItemset(p0, p1) end

---@param toggle boolean
function IsInLoadingScreen(toggle) end

---@return boolean
function IsInPowerSavingMode() end

---@return boolean
function IsInVehicleCamDisabled() end

---@param incidentId number
---@return boolean
function IsIncidentValid(incidentId) end

---@param padIndex number
---@return boolean
function IsInputDisabled(padIndex) end

---@param padIndex number
---@return boolean
function IsInputJustDisabled(padIndex) end

---@param interiorID number
---@return boolean
function IsInteriorCapped(interiorID) end

---@param interior number
---@return boolean
function IsInteriorDisabled(interior) end

---@param interior number
---@param entitySetName string
---@return boolean
function IsInteriorEntitySetActive(interior, entitySetName) end

---@param interior number
---@param entitySetName string
---@return boolean
function IsInteriorPropEnabled(interior, entitySetName) end

---@param interiorID number
---@return boolean
function IsInteriorReady(interiorID) end

---@return boolean
function IsInteriorRenderingDisabled() end

---@return boolean
function IsInteriorScene() end

---@param iplName string
---@return boolean
function IsIplActive(iplName) end

---@param p0 number
---@return boolean
function IsItemsetValid(p0) end

---@return boolean
function IsJapaneseVersion() end

---@return boolean
function IsLoadingPromptBeingDisplayed() end

---@return boolean
function IsLookInverted() end

---@return boolean
function IsMedicalDisabled() end

---@return boolean
function IsMemoryCardInUse() end

---@return boolean
function IsMessageBeingDisplayed() end

---@return boolean
function IsMinigameInProgress() end

---@param x number
---@param y number
---@param z number
---@return boolean
function IsMinimapAreaRevealed(x, y, z) end

---@return boolean
function IsMinimapInInterior() end

---@return boolean
function IsMinimapRendering() end

---@return boolean
function IsMissionCompletePlaying() end

---@return boolean
function IsMissionCompleteReadyForUi() end

---@param blip Blip
---@return boolean
function IsMissionCreatorBlip(blip) end

---@param newsStory number
---@return boolean
function IsMissionNewsStoryUnlocked(newsStory) end

---@param vehicle Vehicle
---@return boolean
function IsMissionTrain(vehicle) end

---@return boolean
function IsMobileInterferenceActive() end

---@return boolean
function IsMobilePhoneCallOngoing() end

---@return boolean
function IsMobilePhoneRadioActive() end

---@param model string|Hash
---@return boolean
function IsModelAPed(model) end

---@param model string|Hash
---@return boolean
function IsModelAVehicle(model) end

---@param model string|Hash
---@return boolean
function IsModelInCdimage(model) end

---@param model string|Hash
---@return boolean
function IsModelValid(model) end

---@param ped Ped
---@return boolean
function IsMountedWeaponTaskUnderneathDrivingTask(ped) end

---@return boolean
function IsMouseCursorAboveInstructionalButtons() end

---@return boolean
function IsMouseRolledOverInstructionalButtons() end

---@param ped Ped
---@return boolean
function IsMoveBlendRatioRunning(ped) end
