---@meta

function AbortTextChat() end

---@param value number
---@return number
function Absf(value) end

---@param value number
---@return number
function Absi(value) end

---@param p0 number
---@return number
function Acos(p0) end

---@param mode string
function ActivateAudioSlowmoMode(mode) end

---@param camTo number
---@param camFrom number
---@param duration number
---@param easeLocation number
---@param easeRotation number
---@param easeFove number
function ActivateCamWithInterpAndFovCurve(camTo, camFrom, duration, easeLocation, easeRotation, easeFove) end

---@param netID number
---@param toggle boolean
function ActivateDamageTrackerOnNetworkId(netID, toggle) end

---@param player Player
---@param toggle boolean
function ActivateDamageTrackerOnPlayer(player, toggle) end

---@param menuhash string|Hash
---@param togglePause boolean
---@param component number
function ActivateFrontendMenu(menuhash, togglePause, component) end

---@param interior number
---@param entitySetName string
function ActivateInteriorEntitySet(interior, entitySetName) end

---@param entity Entity
function ActivatePhysics(entity) end

function ActivateRockstarEditor() end

function ActivateTimecycleEditor() end

---@param captionString string
---@param condensedCaptionString string
function ActivityFeedCreate(captionString, condensedCaptionString) end

---@param plane number
---@return boolean
function AddAMarkerOverVehicle(plane) end

---@param ped Ped
---@param weaponHash string|Hash
---@param ammo number
function AddAmmoToPed(ped, weaponHash, ammo) end

---@param ped Ped
---@param ammoType string|Hash
---@param ammo number
function AddAmmoToPedByType(ped, ammoType, ammo) end

---@param ped Ped
---@param amount number
function AddArmourToPed(ped, amount) end

---@param submixId number
---@param outputSubmixId number
function AddAudioSubmixOutput(submixId, outputSubmixId) end

---@param modelNameHash number
function AddAuthorizedParachuteModel(modelNameHash) end

---@param modelNameHash number
function AddAuthorizedParachutePackModel(modelNameHash) end

---@param x number
---@param y number
---@param z number
---@param width number
---@param height number
---@return number
function AddBlipForArea(x, y, z, width, height) end

---@param x number
---@param y number
---@param z number
---@return Blip
function AddBlipForCoord(x, y, z) end

---@param entity Entity
---@return Blip
function AddBlipForEntity(entity) end

---@param pickup Pickup
---@return number
function AddBlipForPickup(pickup) end

---@param posX number
---@param posY number
---@param posZ number
---@param radius number
---@return Blip
function AddBlipForRadius(posX, posY, posZ, radius) end

---@param camera number
---@param x number
---@param y number
---@param z number
---@param xRot number
---@param yRot number
---@param zRot number
---@param length number
---@param p8 number
---@param transitionType number
function AddCamSplineNode(camera, x, y, z, xRot, yRot, zRot, length, p8, transitionType) end

---@param cam Cam
---@param cam2 number
---@param length number
---@param p3 number
function AddCamSplineNodeUsingCamera(cam, cam2, length, p3) end

---@param cam Cam
---@param cam2 number
---@param p2 number
---@param p3 number
function AddCamSplineNodeUsingCameraFrame(cam, cam2, p2, p3) end

---@param cam Cam
---@param p1 number
---@param p2 number
function AddCamSplineNodeUsingGameplayFrame(cam, p1, p2) end

---@param vehicle Vehicle
---@param ped Ped
---@param boneIndex number
---@param x1 number
---@param x2 number
---@param x3 number
---@param y1 number
---@param y2 number
---@param y3 number
---@param z1 number
---@param z2 number
---@param z3 number
---@param scale number
---@param p13 number
---@param alpha number
---@return boolean
function AddClanDecalToVehicle(vehicle, ped, boneIndex, x1, x2, x3, y1, y2, y3, z1, z2, z3, scale, p13, alpha) end

---@param conVarFilter string
---@param handler function
---@return number
function AddConvarChangeListener(conVarFilter, handler) end

---@param playerX number
---@param playerY number
---@param playerZ number
---@param radiusX number
---@param radiusY number
---@param radiusZ number
---@param p6 boolean
---@param p7 boolean
---@param p8 boolean
---@param p9 boolean
function AddCoverBlockingArea(playerX, playerY, playerZ, radiusX, radiusY, radiusZ, p6, p7, p8, p9) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 boolean
---@return number
function AddCoverPoint(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param xLow number
---@param yLow number
---@param xHigh number
---@param yHigh number
---@param height number
---@return number
function AddCurrentRise(xLow, yLow, xHigh, yHigh, height) end

---@param decalType number
---@param posX number
---@param posY number
---@param posZ number
---@param dirX number
---@param dirY number
---@param dirZ number
---@param sideX number
---@param sideY number
---@param sideZ number
---@param width number
---@param height number
---@param rCoef number
---@param gCoef number
---@param bCoef number
---@param opacity number
---@param timeout number
---@param isLongRange boolean
---@param isDynamic boolean
---@param useComplexColn boolean
---@return number
function AddDecal(decalType, posX, posY, posZ, dirX, dirY, dirZ, sideX, sideY, sideZ, width, height, rCoef, gCoef, bCoef, opacity, timeout, isLongRange, isDynamic, useComplexColn) end

---@param decalType number
---@param textureDict string
---@param textureName string
function AddDecalToMarker(decalType, textureDict, textureName) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param width number
---@return number
function AddDispatchSpawnBlockingAngledArea(x1, y1, z1, x2, y2, z2, width) end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@return number
function AddDispatchSpawnBlockingArea(x1, y1, x2, y2) end

---@param doorHash string|Hash
---@param modelHash string|Hash
---@param x number
---@param y number
---@param z number
---@param p5 boolean
---@param scriptDoor boolean
---@param isLocal boolean
function AddDoorToSystem(doorHash, modelHash, x, y, z, p5, scriptDoor, isLocal) end

---@param entity Entity
---@param icon string
---@return number
function AddEntityIcon(entity, icon) end

---@param entity Entity
---@param groupName string
---@param fadeIn number
function AddEntityToAudioMixGroup(entity, groupName, fadeIn) end

---@param x number
---@param y number
---@param z number
---@param explosionType number
---@param damageScale number
---@param isAudible boolean
---@param isInvisible boolean
---@param cameraShake number
function AddExplosion(x, y, z, explosionType, damageScale, isAudible, isInvisible, cameraShake) end

---@param x number
---@param y number
---@param z number
---@param explosionType number
---@param explosionFx string|Hash
---@param damageScale number
---@param isAudible boolean
---@param isInvisible boolean
---@param cameraShake number
function AddExplosionWithUserVfx(x, y, z, explosionType, explosionFx, damageScale, isAudible, isInvisible, cameraShake) end

---@param xLow number
---@param yLow number
---@param xHigh number
---@param yHigh number
---@param height number
---@return number
function AddExtraCalmingQuad(xLow, yLow, xHigh, yHigh, height) end

---@param hash string|Hash
function AddFrontendMenuContext(hash) end

---@param configName string
---@param defaultHealth number
---@param defaultArmor number
---@param defaultEndurance number
---@param fatiguedHealthThreshold number
---@param injuredHealthThreshold number
---@param dyingHealthThreshold number
---@param hurtHealthThreshold number
---@param dogTakedownThreshold number
---@param writheFromBulletThreshold number
---@param meleeCardinalFatalAttack boolean
---@param invincible boolean
function AddHealthConfig(configName, defaultHealth, defaultArmor, defaultEndurance, fatiguedHealthThreshold, injuredHealthThreshold, dyingHealthThreshold, hurtHealthThreshold, dogTakedownThreshold, writheFromBulletThreshold, meleeCardinalFatalAttack, invincible) end

---@param x number
---@param y number
---@param z number
---@param p3 number
---@param p4 number
---@return number
function AddHospitalRestart(x, y, z, p3, p4) end

---@param speakerConversationIndex number
---@param context string
---@param subtitle string
---@param listenerNumber number
---@param volumeType number
---@param isRandom boolean
---@param interruptible boolean
---@param ducksRadio boolean
---@param ducksScore boolean
---@param audibility number
---@param headset boolean
---@param dontInterruptForSpecialAbility boolean
---@param isPadSpeakerRoute boolean
function AddLineToConversation(speakerConversationIndex, context, subtitle, listenerNumber, volumeType, isRandom, interruptible, ducksRadio, ducksScore, audibility, headset, dontInterruptForSpecialAbility, isPadSpeakerRoute) end

---@param name string
---@return number
function AddMinimapOverlay(name) end

---@param name string
---@param depth number
---@return number
function AddMinimapOverlayWithDepth(name, depth) end

---@param modelHash string|Hash
---@return boolean
function AddModelToCreatorBudget(modelHash) end

---@param x number
---@param y number
---@param z number
---@param width number
---@param length number
---@param height number
---@param heading number
---@param bPermanent boolean
---@param flags number
---@return number
function AddNavmeshBlockingObject(x, y, z, width, length, height, heading, bPermanent, flags) end

---@param x number
---@param y number
---@param radius number
function AddNavmeshRequiredRegion(x, y, radius) end

---@param addToBrief boolean
function AddNextMessageToPreviousBriefs(addToBrief) end

---@param x number
---@param y number
---@param z number
---@param groundLvl number
---@param width number
---@param transparency number
---@return number
function AddOilDecal(x, y, z, groundLvl, width, transparency) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param explosionType number
---@param damageScale number
---@param isAudible boolean
---@param isInvisible boolean
---@param cameraShake number
function AddOwnedExplosion(ped, x, y, z, explosionType, damageScale, isAudible, isInvisible, cameraShake) end

---@param id1 number
---@param id2 number
function AddPatrolRouteLink(id1, id2) end

---@param id number
---@param guardScenario string
---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param waitTime number
function AddPatrolRouteNode(id, guardScenario, x1, y1, z1, x2, y2, z2, waitTime) end

---@param ped Ped
---@param ammoType string|Hash
---@param ammo number
function AddPedAmmo(ped, ammoType, ammo) end

---@param ped Ped
---@param collection string|Hash
---@param overlay string|Hash
function AddPedDecorationFromHashes(ped, collection, overlay) end

---@param ped Ped
---@param collection string|Hash
---@param overlay string|Hash
function AddPedDecorationFromHashesInCorona(ped, collection, overlay) end

---@param speakerConversationIndex number
---@param ped Ped
---@param voiceName string
function AddPedToConversation(speakerConversationIndex, ped, voiceName) end

---@param x number
---@param y number
---@param z number
---@param groundLvl number
---@param width number
---@param transparency number
---@return number
function AddPetrolDecal(x, y, z, groundLvl, width, transparency) end

---@param x number
---@param y number
---@param z number
---@param p3 number
function AddPetrolTrailDecalInfo(x, y, z, p3) end

---@param pickup Pickup
---@param roomName string
function AddPickupToInteriorRoomByName(pickup, roomName) end

---@param x number
---@param y number
---@param z number
function AddPointToGpsCustomRoute(x, y, z) end

---@param x number
---@param y number
---@param z number
function AddPointToGpsMultiRoute(x, y, z) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@return number
function AddPoliceRestart(p0, p1, p2, p3, p4) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param p6 number
---@param p7 number
---@param p8 boolean
---@return number
function AddPopMultiplierArea(x1, y1, z1, x2, y2, z2, p6, p7, p8) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param pedMultiplier number
---@param vehicleMultiplier number
---@param p6 boolean
---@param p7 boolean
---@return number
function AddPopMultiplierSphere(x, y, z, radius, pedMultiplier, vehicleMultiplier, p6, p7) end

---@param name string
---@param groupHash? number
---@return number
---@return number
function AddRelationshipGroup(name, groupHash) end

---@param origTxd string
---@param origTxn string
---@param newTxd string
---@param newTxn string
function AddReplaceTexture(origTxd, origTxn, newTxd, newTxn) end

---@param value number
function AddReplayStatValue(value) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param speed number
---@param p5 boolean
---@return number
function AddRoadNodeSpeedZone(x, y, z, radius, speed, p5) end

---@param x number
---@param y number
---@param z number
---@param rotX number
---@param rotY number
---@param rotZ number
---@param maxLength number
---@param ropeType number
---@param initLength number
---@param minLength number
---@param lengthChangeRate number
---@param onlyPPU boolean
---@param collisionOn boolean
---@param lockFromFront boolean
---@param timeMultiplier number
---@param breakable boolean
---@param unkPtr? number
---@return number
---@return number
function AddRope(x, y, z, rotX, rotY, rotZ, maxLength, ropeType, initLength, minLength, lengthChangeRate, onlyPPU, collisionOn, lockFromFront, timeMultiplier, breakable, unkPtr) end

---@param posMinX number
---@param posMinY number
---@param posMinZ number
---@param posMaxX number
---@param posMaxY number
---@param posMaxZ number
---@param network boolean
---@param cancelActive boolean
---@param blockPeds boolean
---@param blockVehicles boolean
---@return number
function AddScenarioBlockingArea(posMinX, posMinY, posMinZ, posMaxX, posMaxY, posMaxZ, network, cancelActive, blockPeds, blockVehicles) end

---@param name string
---@param model string|Hash
---@param p2 number
---@param p3 number
function AddScriptToRandomPed(name, model, p2, p3) end

---@param eventType number
---@param x number
---@param y number
---@param z number
---@param duration number
---@return number
function AddShockingEventAtPosition(eventType, x, y, z, duration) end

---@param eventType number
---@param entity Entity
---@param duration number
---@return number
function AddShockingEventForEntity(eventType, entity, duration) end

---@param x number
---@param y number
---@param z number
---@param explosionType number
---@param explosionFx string|Hash
---@param damageScale number
---@param isAudible boolean
---@param isInvisible boolean
---@param cameraShake number
function AddSpecfxExplosion(x, y, z, explosionType, explosionFx, damageScale, isAudible, isInvisible, cameraShake) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param speed number
---@param p5 boolean
---@return number
function AddSpeedZoneForCoord(x, y, z, radius, speed, p5) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param x3 number
---@param y3 number
---@param z3 number
---@param x4 number
---@param y4 number
---@param z4 number
---@param camX number
---@param camY number
---@param camZ number
---@param unk1 number
---@param unk2 number
---@param unk3 number
---@return number
function AddStuntJump(x1, y1, z1, x2, y2, z2, x3, y3, z3, x4, y4, z4, camX, camY, camZ, unk1, unk2, unk3) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param radius1 number
---@param x3 number
---@param y3 number
---@param z3 number
---@param x4 number
---@param y4 number
---@param z4 number
---@param radius2 number
---@param camX number
---@param camY number
---@param camZ number
---@param unk1 number
---@param unk2 number
---@param unk3 number
---@return number
function AddStuntJumpAngled(x1, y1, z1, x2, y2, z2, radius1, x3, y3, z3, x4, y4, z4, radius2, camX, camY, camZ, unk1, unk2, unk3) end

---@param x number
---@param y number
---@param z number
function AddTacticalAnalysisPoint(x, y, z) end

---@param modifierName1 string
---@param modifierName2 string
function AddTcmodifierOverride(modifierName1, modifierName2) end

---@param p0 string
---@param p1 number
function AddTextComponentAppTitle(p0, p1) end

---@param value number
---@param decimalPlaces number
function AddTextComponentFloat(value, decimalPlaces) end

---@param value number
---@param commaSeparated boolean
function AddTextComponentFormattedInteger(value, commaSeparated) end

---@param value number
function AddTextComponentInteger(value) end

---@param labelName string
function AddTextComponentItemString(labelName) end

---@param _string string
function AddTextComponentScaleform(_string) end

---@param text string
function AddTextComponentString(text) end

---@param website string
function AddTextComponentString2(website) end

---@param _string string
function AddTextComponentString3(_string) end

---@param blip Blip
function AddTextComponentSubstringBlipName(blip) end

---@param _string string
function AddTextComponentSubstringKeyboardDisplay(_string) end

---@param p0 string
---@param p1 number
function AddTextComponentSubstringPhoneNumber(p0, p1) end

---@param text string
function AddTextComponentSubstringPlayerName(text) end

---@param labelName string
function AddTextComponentSubstringTextLabel(labelName) end

---@param gxtEntryHash string|Hash
function AddTextComponentSubstringTextLabelHashKey(gxtEntryHash) end

---@param timestamp number
---@param format number
function AddTextComponentSubstringTime(timestamp, format) end

---@param website string
function AddTextComponentSubstringWebsite(website) end

---@param entryKey string
---@param entryText string
function AddTextEntry(entryKey, entryText) end

---@param entryKey string|Hash
---@param entryText string
function AddTextEntryByHash(entryKey, entryText) end

---@param hours number
---@param minutes number
---@param seconds number
function AddToClockTime(hours, minutes, seconds) end

---@param p0 number
---@param p1 number
---@return boolean
function AddToItemset(p0, p1) end

---@param gamerTagId number
---@return boolean
function AddTrevorRandomModifier(gamerTagId) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@return number
function AddVehicleCombatAngledAvoidanceArea(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@return number
function AddVehicleCombatAvoidanceArea(p0, p1, p2, p3, p4, p5, p6) end

---@param vehicle Vehicle
---@param ped Ped
---@param boneIndex number
---@param x1 number
---@param x2 number
---@param x3 number
---@param y1 number
---@param y2 number
---@param y3 number
---@param z1 number
---@param z2 number
---@param z3 number
---@param scale number
---@param p13 number
---@param alpha number
---@return boolean
function AddVehicleCrewEmblem(vehicle, ped, boneIndex, x1, x2, x3, y1, y2, y3, z1, z2, z3, scale, p13, alpha) end

---@param vehicle Vehicle
function AddVehiclePhoneExplosiveDevice(vehicle) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
---@param p6 number
function AddVehicleStuckCheckWithWarp(p0, p1, p2, p3, p4, p5, p6) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
function AddVehicleSubtaskAttackCoord(ped, x, y, z) end

---@param ped Ped
---@param ped2 number
function AddVehicleSubtaskAttackPed(ped, ped2) end

---@param vehicle Vehicle
function AddVehicleUpsidedownCheck(vehicle) end

function AdjustNextPosSizeAsNormalized_16_9() end

---@param hour number
---@param minute number
---@param second number
function AdvanceClockTimeTo(hour, minute, second) end

---@param vehicle Vehicle
function AllowAmbientVehiclesToAvoidAdverseConditions(vehicle) end

---@param allow boolean
function AllowDisplayOfMultiplayerCashText(allow) end

---@param toggle boolean
function AllowMissionCreatorWarp(toggle) end

function AllowPauseMenuWhenDeadThisFrame() end

function AllowPlayerSwitchAscent() end

function AllowPlayerSwitchDescent() end

function AllowPlayerSwitchOutro() end

function AllowPlayerSwitchPan() end

---@param toggle boolean
function AllowSonarBlips(toggle) end

---@param p0 number
---@param distance number
function AnimateGameplayCamZoom(p0, distance) end
