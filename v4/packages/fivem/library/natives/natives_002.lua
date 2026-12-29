---@meta

---@param cam Cam
---@param p1 string
---@param p2 string
---@param p3 string
---@param amplitude number
function AnimatedShakeCam(cam, p1, p2, p3, amplitude) end

---@param p0 string
---@param p1 string
---@param p2 string
---@param p3 number
function AnimatedShakeScriptGlobal(p0, p1, p2, p3) end

---@param effectName string
---@return number
function AnimpostfxGetUnk(effectName) end

---@param effectName string
---@return boolean
function AnimpostfxIsRunning(effectName) end

---@param effectName string
---@param duration number
---@param looped boolean
function AnimpostfxPlay(effectName, duration, looped) end

---@param effectName string
function AnimpostfxStop(effectName) end

function AnimpostfxStopAll() end

---@param effectName string
function AnimpostfxStopAndDoUnk(effectName) end

---@param vehicle Vehicle
---@return boolean
function AnyPassengersRappeling(vehicle) end

function AppClearBlock() end

function AppCloseApp() end

function AppCloseBlock() end

---@return boolean
function AppDataValid() end

---@param appName string
---@return boolean
function AppDeleteAppData(appName) end

---@return number
function AppGetDeletedFileStatus() end

---@param property string
---@return number
function AppGetFloat(property) end

---@param property string
---@return number
function AppGetInt(property) end

---@param property string
---@return string
function AppGetString(property) end

---@return boolean
function AppHasLinkedSocialClubAccount() end

---@param appName string
---@return boolean
function AppHasSyncedData(appName) end

function AppSaveData() end

---@param appName string
function AppSetApp(appName) end

---@param blockName string
function AppSetBlock(blockName) end

---@param property string
---@param value number
function AppSetFloat(property, value) end

---@param property string
---@param value number
function AppSetInt(property, value) end

---@param property string
---@param value string
function AppSetString(property, value) end

---@param ped Ped
---@param damageAmount number
---@param armorFirst boolean
function ApplyDamageToPed(ped, damageAmount, armorFirst) end

---@param entity Entity
---@param forceType number
---@param x number
---@param y number
---@param z number
---@param offX number
---@param offY number
---@param offZ number
---@param nComponent number
---@param bLocalForce boolean
---@param bLocalOffset boolean
---@param bScaleByMass boolean
---@param bPlayAudio boolean
---@param bScaleByTimeWarp boolean
function ApplyForceToEntity(entity, forceType, x, y, z, offX, offY, offZ, nComponent, bLocalForce, bLocalOffset, bScaleByMass, bPlayAudio, bScaleByTimeWarp) end

---@param entity Entity
---@param forceType number
---@param x number
---@param y number
---@param z number
---@param nComponent number
---@param bLocalForce boolean
---@param bScaleByMass boolean
---@param bApplyToChildren boolean
function ApplyForceToEntityCenterOfMass(entity, forceType, x, y, z, nComponent, bLocalForce, bScaleByMass, bApplyToChildren) end

---@param posX number
---@param posY number
---@param posZ number
---@param vecX number
---@param vecY number
---@param vecZ number
---@param impulse number
function ApplyImpulseToCloth(posX, posY, posZ, vecX, vecY, vecZ, impulse) end

---@param ped Ped
---@param boneIndex number
---@param xRot number
---@param yRot number
---@param zRot number
---@param woundType string
function ApplyPedBlood(ped, boneIndex, xRot, yRot, zRot, woundType) end

---@param ped Ped
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4? number
---@return number
function ApplyPedBloodByZone(ped, p1, p2, p3, p4) end

---@param ped Ped
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
function ApplyPedBloodDamageByZone(ped, p1, p2, p3, p4) end

---@param ped Ped
---@param component number
---@param u number
---@param v number
---@param rotation number
---@param scale number
---@param forcedFrame number
---@param preAge number
---@param bloodName string
function ApplyPedBloodSpecific(ped, component, u, v, rotation, scale, forcedFrame, preAge, bloodName) end

---@param ped Ped
---@param damageZone number
---@param xOffset number
---@param yOffset number
---@param heading number
---@param scale number
---@param alpha number
---@param variation number
---@param fadeIn boolean
---@param decalName string
function ApplyPedDamageDecal(ped, damageZone, xOffset, yOffset, heading, scale, alpha, variation, fadeIn, decalName) end

---@param ped Ped
---@param damagePack string
---@param damage number
---@param mult number
function ApplyPedDamagePack(ped, damagePack, damage, mult) end

---@param ped Ped
---@param collection string|Hash
---@param overlay string|Hash
function ApplyPedOverlay(ped, collection, overlay) end

---@param numEntries number
---@param msPerCycle number
---@return boolean
function ApplyWeatherCycles(numEntries, msPerCycle) end

---@return boolean
function AreAllNavmeshRegionsLoaded() end

---@param vehicle Vehicle
---@return boolean
function AreAllVehicleWindowsIntact(vehicle) end

---@param vehicle Vehicle
---@return boolean
function AreAnyVehicleSeatsFree(vehicle) end

---@param aircraft number
---@return boolean
function AreBombBayDoorsOpen(aircraft) end

---@param x number
---@param y number
---@param z number
---@return boolean
function AreCoordsCollidingWithExterior(x, y, z) end

---@param garageHash string|Hash
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
---@param p4 number
---@return boolean
function AreEntitiesEntirelyInsideGarage(garageHash, p1, p2, p3, p4) end

---@param vehicle Vehicle
---@return boolean
function AreHeliStubWingsDeployed(vehicle) end

---@param timeA number
---@param timeB number
---@return boolean
function AreIntegersEqual(timeA, timeB) end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@return boolean
function AreNodesLoadedForArea(x1, y1, x2, y2) end

---@param vehicle Vehicle
---@return boolean
function AreOutriggerLegsDeployed(vehicle) end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@return boolean
function ArePathNodesLoadedInArea(x1, y1, x2, y2) end

---@param vehicle Vehicle
---@param checkForZeroHealth boolean
---@return boolean
function ArePlaneControlPanelsIntact(vehicle, checkForZeroHealth) end

---@param plane number
---@return boolean
function ArePlanePropellersIntact(plane) end

---@param plane number
---@return boolean
function ArePlaneWingsIntact(plane) end

---@param player Player
---@return boolean
function ArePlayerFlashingStarsAboutToDrop(player) end

---@param player Player
---@return boolean
function ArePlayerStarsGreyedOut(player) end

---@return boolean
function AreProfileSettingsValid() end

---@param plane number
---@return boolean
function ArePropellersUndamaged(plane) end

---@param string1 string
---@param string2 string
---@return boolean
function AreStringsEqual(string1, string2) end

---@param plane number
---@return boolean
function AreVehicleWingsIntact(plane) end

---@param value boolean
---@return number
function ArrayValueAddBoolean(value) end

---@param value number
---@return number
function ArrayValueAddFloat(value) end

---@param value number
---@return number
function ArrayValueAddInteger(value) end

---@param arrayData number
---@return number
---@return number
function ArrayValueAddObject(arrayData) end

---@param value string
---@return number
function ArrayValueAddString(value) end

---@param valueX number
---@param valueY number
---@param valueZ number
---@return number
function ArrayValueAddVector3(valueX, valueY, valueZ) end

---@param arrayIndex number
---@return boolean
---@return number
function ArrayValueGetBoolean(arrayIndex) end

---@param arrayIndex number
---@return number
---@return number
function ArrayValueGetFloat(arrayIndex) end

---@param arrayIndex number
---@return number
---@return number
function ArrayValueGetInteger(arrayIndex) end

---@param arrayIndex number
---@return number
---@return number
function ArrayValueGetObject(arrayIndex) end

---@param arrayData number
---@return number
---@return number
function ArrayValueGetSize(arrayData) end

---@param arrayIndex number
---@return string
---@return number
function ArrayValueGetString(arrayIndex) end

---@param arrayIndex number
---@return number
---@return number
function ArrayValueGetType(arrayIndex) end

---@param arrayIndex number
---@return vector3
---@return number
function ArrayValueGetVector3(arrayIndex) end

---@param value number
---@return number
function Asin(value) end

---@param ped Ped
---@param targetPed number
function AssignPlayerToPed(ped, targetPed) end

function AssistedMovementCloseRoute() end

function AssistedMovementFlushRoute() end

---@param route string
---@return boolean
function AssistedMovementIsRouteLoaded(route) end

---@param dist number
function AssistedMovementOverrideLoadDistanceThisFrame(dist) end

---@param route string
function AssistedMovementRemoveRoute(route) end

---@param route string
function AssistedMovementRequestRoute(route) end

---@param route string
---@param props number
function AssistedMovementSetRouteProperties(route, props) end

---@param p0 number
---@return number
function Atan(p0) end

---@param p0 number
---@param p1 number
---@return number
function Atan2(p0, p1) end

---@param cam Cam
---@param entity Entity
---@param xOffset number
---@param yOffset number
---@param zOffset number
---@param isRelative boolean
function AttachCamToEntity(cam, entity, xOffset, yOffset, zOffset, isRelative) end

---@param cam Cam
---@param ped Ped
---@param boneIndex number
---@param xOffset number
---@param yOffset number
---@param zOffset number
---@param isRelative boolean
function AttachCamToPedBone(cam, ped, boneIndex, xOffset, yOffset, zOffset, isRelative) end

---@param cam Cam
---@param ped Ped
---@param boneIndex number
---@param xRot number
---@param yRot number
---@param zRot number
---@param xOffset number
---@param yOffset number
---@param zOffset number
---@param isRelative boolean
function AttachCamToPedBone_2(cam, ped, boneIndex, xRot, yRot, zRot, xOffset, yOffset, zOffset, isRelative) end

---@param cam Cam
---@param vehicle Vehicle
---@param boneIndex number
---@param relativeRotation boolean
---@param rotX number
---@param rotY number
---@param rotZ number
---@param offX number
---@param offY number
---@param offZ number
---@param fixedDirection boolean
function AttachCamToVehicleBone(cam, vehicle, boneIndex, relativeRotation, rotX, rotY, rotZ, offX, offY, offZ, fixedDirection) end

---@param handler number
---@param container number
function AttachContainerToHandlerFrame(handler, container) end

---@param ropeId number
---@param ent1 number
---@param ent2 number
---@param ent1_x number
---@param ent1_y number
---@param ent1_z number
---@param ent2_x number
---@param ent2_y number
---@param ent2_z number
---@param length number
---@param p10 boolean
---@param p11 boolean
---@param boneName1 string
---@param boneName2 string
function AttachEntitiesToRope(ropeId, ent1, ent2, ent1_x, ent1_y, ent1_z, ent2_x, ent2_y, ent2_z, length, p10, p11, boneName1, boneName2) end

---@param entity1 number
---@param entity2 number
---@param entityBone number
---@param entityBone2 number
---@param p4 boolean
---@param p5 boolean
function AttachEntityBoneToEntityBone(entity1, entity2, entityBone, entityBone2, p4, p5) end

---@param entity1 number
---@param entity2 number
---@param entityBone number
---@param entityBone2 number
---@param p4 boolean
---@param p5 boolean
function AttachEntityBoneToEntityBonePhysically(entity1, entity2, entityBone, entityBone2, p4, p5) end

---@param vehicle Vehicle
---@param entity Entity
---@param p2 number
---@param x number
---@param y number
---@param z number
function AttachEntityToCargobob(vehicle, entity, p2, x, y, z) end

---@param entity1 number
---@param entity2 number
---@param boneIndex number
---@param xPos number
---@param yPos number
---@param zPos number
---@param xRot number
---@param yRot number
---@param zRot number
---@param p9 boolean
---@param useSoftPinning boolean
---@param collision boolean
---@param isPed boolean
---@param rotationOrder number
---@param syncRot boolean
function AttachEntityToEntity(entity1, entity2, boneIndex, xPos, yPos, zPos, xRot, yRot, zRot, p9, useSoftPinning, collision, isPed, rotationOrder, syncRot) end

---@param entity1 number
---@param entity2 number
---@param boneIndex1 number
---@param boneIndex2 number
---@param xPos1 number
---@param yPos1 number
---@param zPos1 number
---@param xPos2 number
---@param yPos2 number
---@param zPos2 number
---@param xRot number
---@param yRot number
---@param zRot number
---@param breakForce number
---@param fixedRot boolean
---@param p15 boolean
---@param collision boolean
---@param teleport boolean
---@param p18 number
function AttachEntityToEntityPhysically(entity1, entity2, boneIndex1, boneIndex2, xPos1, yPos1, zPos1, xPos2, yPos2, zPos2, xRot, yRot, zRot, breakForce, fixedRot, p15, collision, teleport, p18) end

---@param pickupObject number
---@param ped Ped
function AttachPortablePickupToPed(pickupObject, ped) end

---@param ropeId number
---@param entity Entity
---@param x number
---@param y number
---@param z number
---@param p5 boolean
function AttachRopeToEntity(ropeId, entity, x, y, z, p5) end

---@param sceneID number
---@param entity Entity
---@param boneIndex number
function AttachSynchronizedSceneToEntity(sceneID, entity, boneIndex) end

---@param entity Entity
function AttachTvAudioToEntity(entity) end

---@param vehicle Vehicle
---@param trailer number
---@param offsetX number
---@param offsetY number
---@param offsetZ number
---@param coordsX number
---@param coordsY number
---@param coordsZ number
---@param rotationX number
---@param rotationY number
---@param rotationZ number
---@param disableColls number
function AttachVehicleOnToTrailer(vehicle, trailer, offsetX, offsetY, offsetZ, coordsX, coordsY, coordsZ, rotationX, rotationY, rotationZ, disableColls) end

---@param cargobob number
---@param vehicle Vehicle
---@param vehicleBoneIndex number
---@param x number
---@param y number
---@param z number
function AttachVehicleToCargobob(cargobob, vehicle, vehicleBoneIndex, x, y, z) end

---@param towTruck number
---@param vehicle Vehicle
---@param rear boolean
---@param hookOffsetX number
---@param hookOffsetY number
---@param hookOffsetZ number
function AttachVehicleToTowTruck(towTruck, vehicle, rear, hookOffsetX, hookOffsetY, hookOffsetZ) end

---@param vehicle Vehicle
---@param trailer number
---@param radius number
function AttachVehicleToTrailer(vehicle, trailer, radius) end

---@return boolean
function AudioIsScriptedMusicPlaying() end

---@param event number
---@param amountReceived number
---@return boolean
---@return number
function BadSportPlayerLeftDetected(event, amountReceived) end

function BeginEnumeratingThreads() end

---@param p0 number
---@param p1 number
function BeginReplayStats(p0, p1) end

---@param scaleform number
---@param methodName string
---@return boolean
function BeginScaleformMovieMethod(scaleform, methodName) end

---@param hudComponent number
---@param methodName string
---@return boolean
function BeginScaleformMovieMethodHudComponent(hudComponent, methodName) end

---@param functionName string
---@return boolean
function BeginScaleformMovieMethodN(functionName) end

---@param functionName string
---@return boolean
function BeginScaleformMovieMethodOnFrontend(functionName) end

---@param functionName string
---@return boolean
function BeginScaleformMovieMethodOnFrontendHeader(functionName) end

---@param functionName string
---@return boolean
function BeginScaleformMovieMethodV(functionName) end

---@param hudComponent number
---@param methodName string
---@return boolean
function BeginScaleformScriptHudMovieMethod(hudComponent, methodName) end

function BeginSrl() end

---@return boolean
function BeginTakeHighQualityPhoto() end

---@return boolean
function BeginTakeMissionCreatorPhoto() end

---@param _string string
function BeginTextCommandBusyString(_string) end

---@param _string string
function BeginTextCommandBusyspinnerOn(_string) end

---@param text string
function BeginTextCommandClearPrint(text) end

---@param inputType string
function BeginTextCommandDisplayHelp(inputType) end

---@param text string
function BeginTextCommandDisplayText(text) end

---@param text string
function BeginTextCommandGetWidth(text) end

---@param text string
function BeginTextCommandIsMessageDisplayed(text) end

---@param labelName string
function BeginTextCommandIsThisHelpMessageBeingDisplayed(labelName) end

---@param entry string
function BeginTextCommandLineCount(entry) end

---@param p0 string
function BeginTextCommandObjective(p0) end

---@param gxtEntry string
function BeginTextCommandOverrideButtonText(gxtEntry) end

---@param GxtEntry string
function BeginTextCommandPrint(GxtEntry) end
