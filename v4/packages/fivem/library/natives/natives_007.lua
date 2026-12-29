---@meta

---@param ped Ped
---@return boolean
function DoesPedHaveAiBlip(ped) end

---@param pickup Pickup
---@return boolean
function DoesPickupExist(pickup) end

---@param pickupObject number
---@return boolean
function DoesPickupObjectExist(pickupObject) end

---@param pickupHash string|Hash
---@param x number
---@param y number
---@param z number
---@param radius number
---@return boolean
function DoesPickupOfTypeExistInArea(pickupHash, x, y, z, radius) end

---@param playerSrc string
---@return boolean
function DoesPlayerExist(playerSrc) end

---@param playerSrc string
---@param skuId number
---@return boolean
function DoesPlayerOwnSku(playerSrc, skuId) end

---@param playerSrc string
---@param skuId number
---@return boolean
function DoesPlayerOwnSkuExt(playerSrc, skuId) end

---@return boolean
function DoesPlayerVehHaveRadio() end

---@param id number
---@return boolean
function DoesPopMultiplierAreaExist(id) end

---@param id number
---@return boolean
function DoesPopMultiplierSphereExist(id) end

---@param object Object
---@return boolean
function DoesRayfireMapObjectExist(object) end

---@param groupHash string|Hash
---@return boolean
function DoesRelationshipGroupExist(groupHash) end

---@param ropeId number
---@return boolean
function DoesRopeBelongToThisScript(ropeId) end

---@param ropeId number
---@return boolean
---@return number
function DoesRopeExist(ropeId) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@return boolean
function DoesScenarioBlockingAreaExist(x1, y1, z1, x2, y2, z2) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param b boolean
---@return boolean
function DoesScenarioExistInArea(x, y, z, radius, b) end

---@param scenarioGroup string
---@return boolean
function DoesScenarioGroupExist(scenarioGroup) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 string
---@param p4 number
---@param p5 boolean
---@return boolean
function DoesScenarioOfTypeExistInArea(p0, p1, p2, p3, p4, p5) end

---@param scriptName string
---@return boolean
function DoesScriptExist(scriptName) end

---@param vehicleGenerator number
---@return boolean
function DoesScriptVehicleGeneratorExist(vehicleGenerator) end

---@param scriptHash string|Hash
---@return boolean
function DoesScriptWithNameHashExist(scriptHash) end

---@param x number
---@param y number
---@param z number
---@return boolean
function DoesScriptedCoverPointExistAtCoords(x, y, z) end

---@param componentHash string|Hash
---@param restrictionTagHash string|Hash
---@param componentId number
---@return boolean
function DoesShopPedApparelHaveRestrictionTag(componentHash, restrictionTagHash, componentId) end

---@param gxt string
---@return boolean
function DoesTextBlockExist(gxt) end

---@param gxt string
---@return boolean
function DoesTextLabelExist(gxt) end

---@param modifierName string
---@param varName string
---@return boolean
function DoesTimecycleModifierHasVar(modifierName, varName) end

---@param train number
---@return boolean
function DoesTrainStopAtStations(train) end

---@param vehicle Vehicle
---@return boolean
function DoesVehicleAllowRappel(vehicle) end

---@param decorator string
---@return boolean
function DoesVehicleExistWithDecorator(decorator) end

---@param vehicle Vehicle
---@param p1 number
---@return boolean
function DoesVehicleHaveCrewEmblem(vehicle, p1) end

---@param vehicle Vehicle
---@param p1 number
---@return boolean
function DoesVehicleHaveDecal(vehicle, p1) end

---@param vehicle Vehicle
---@param doorIndex number
---@return boolean
function DoesVehicleHaveDoor(vehicle, doorIndex) end

---@param vehicle Vehicle
---@return boolean
function DoesVehicleHaveJumpingAbility(vehicle) end

---@param vehicle Vehicle
---@return boolean
function DoesVehicleHaveLandingGear(vehicle) end

---@param vehicle Vehicle
---@return boolean
function DoesVehicleHaveParachute(vehicle) end

---@param vehicle Vehicle
---@return boolean
function DoesVehicleHaveRetractableWheels(vehicle) end

---@param vehicle Vehicle
---@return boolean
function DoesVehicleHaveRocketBoost(vehicle) end

---@param vehicle Vehicle
---@return boolean
function DoesVehicleHaveRoof(vehicle) end

---@param vehicle Vehicle
---@return boolean
function DoesVehicleHaveSearchlight(vehicle) end

---@param vehicle Vehicle
---@return boolean
function DoesVehicleHaveStuckVehicleCheck(vehicle) end

---@param vehicle Vehicle
---@return boolean
function DoesVehicleHaveWeapons(vehicle) end

---@param vehicle Vehicle
---@param tyreIndex number
---@return boolean
function DoesVehicleTyreExist(vehicle, tyreIndex) end

---@param vehicle Vehicle
---@return boolean
function DoesVehicleUseFuel(vehicle) end

---@param weaponHash string|Hash
---@param componentHash string|Hash
---@return boolean
function DoesWeaponTakeWeaponComponent(weaponHash, componentHash) end

---@param p0 boolean
function DontRenderInGameUi(p0) end

function DontTiltMinimapThisFrame() end

---@param modelHash string|Hash
---@param x number
---@param y number
---@param z number
---@param locked boolean
---@param xRotMult number
---@param yRotMult number
---@param zRotMult number
function DoorControl(modelHash, x, y, z, locked, xRotMult, yRotMult, zRotMult) end

---@param x number
---@param y number
---@param z number
---@param modelHash string|Hash
---@param doorOutPointer? number
---@return boolean
---@return number
function DoorSystemFindExistingDoor(x, y, z, modelHash, doorOutPointer) end

---@return any
function DoorSystemGetActive() end

---@param doorHash string|Hash
---@return number
function DoorSystemGetAutomaticDistance(doorHash) end

---@param doorHash string|Hash
---@return number
function DoorSystemGetDoorPendingState(doorHash) end

---@param doorHash string|Hash
---@return number
function DoorSystemGetDoorState(doorHash) end

---@param doorHash string|Hash
---@return boolean
function DoorSystemGetIsPhysicsLoaded(doorHash) end

---@param doorHash string|Hash
---@return number
function DoorSystemGetOpenRatio(doorHash) end

---@return number
function DoorSystemGetSize() end

---@param doorHash string|Hash
---@param distance number
---@param requestDoor boolean
---@param forceUpdate boolean
function DoorSystemSetAutomaticDistance(doorHash, distance, requestDoor, forceUpdate) end

---@param doorHash string|Hash
---@param rate number
---@param requestDoor boolean
---@param forceUpdate boolean
function DoorSystemSetAutomaticRate(doorHash, rate, requestDoor, forceUpdate) end

---@param doorHash string|Hash
---@param state number
---@param requestDoor boolean
---@param forceUpdate boolean
function DoorSystemSetDoorState(doorHash, state, requestDoor, forceUpdate) end

---@param doorHash string|Hash
---@param toggle boolean
function DoorSystemSetHoldOpen(doorHash, toggle) end

---@param doorHash string|Hash
---@param ajar number
---@param requestDoor boolean
---@param forceUpdate boolean
function DoorSystemSetOpenRatio(doorHash, ajar, requestDoor, forceUpdate) end

---@param doorHash string|Hash
---@param removed boolean
---@param requestDoor boolean
---@param forceUpdate boolean
function DoorSystemSetSpringRemoved(doorHash, removed, requestDoor, forceUpdate) end

function DownloadCheck() end

---@param binkMovie number
---@param posX number
---@param posY number
---@param scaleX number
---@param scaleY number
---@param rotation number
---@param r number
---@param g number
---@param b number
---@param a number
function DrawBinkMovie(binkMovie, posX, posY, scaleX, scaleY, rotation, r, g, b, a) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param red number
---@param green number
---@param blue number
---@param alpha number
function DrawBox(x1, y1, z1, x2, y2, z2, red, green, blue, alpha) end

---@param posX number
---@param posY number
---@param posZ number
---@param size number
---@param alpha number
---@param red number
---@param green number
---@param blue number
---@param intensity number
---@param zBias number
---@param dirX number
---@param dirY number
---@param dirZ number
---@param viewThreshold number
---@param innerAngle number
---@param outerAngle number
---@param flags number
function DrawCorona(posX, posY, posZ, size, alpha, red, green, blue, intensity, zBias, dirX, dirY, dirZ, viewThreshold, innerAngle, outerAngle, flags) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param r number
---@param g number
---@param b number
---@param a number
function DrawDebugBox(x1, y1, z1, x2, y2, z2, r, g, b, a) end

---@param x number
---@param y number
---@param z number
---@param size number
---@param red number
---@param green number
---@param blue number
---@param alpha number
function DrawDebugCross(x, y, z, size, red, green, blue, alpha) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param r number
---@param g number
---@param b number
---@param a number
function DrawDebugLine(x1, y1, z1, x2, y2, z2, r, g, b, a) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param r1 number
---@param g1 number
---@param b1 number
---@param r2 number
---@param g2 number
---@param b2 number
---@param alpha1 number
---@param alpha2 number
function DrawDebugLineWithTwoColours(x1, y1, z1, x2, y2, z2, r1, g1, b1, r2, g2, b2, alpha1, alpha2) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param red number
---@param green number
---@param blue number
---@param alpha number
function DrawDebugSphere(x, y, z, radius, red, green, blue, alpha) end

---@param text string
---@param x number
---@param y number
---@param z number
---@param red number
---@param green number
---@param blue number
---@param alpha number
function DrawDebugText(text, x, y, z, red, green, blue, alpha) end

---@param text string
---@param x number
---@param y number
---@param z number
---@param red number
---@param green number
---@param blue number
---@param alpha number
function DrawDebugText_2d(text, x, y, z, red, green, blue, alpha) end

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
function DrawFrontendAlert(labelTitle, labelMsg, p2, p3, labelMsg2, p5, p6, p7, p8, p9, background, errorCode) end

---@param matrixPtr number
---@param id string
---@return boolean
function DrawGizmo(matrixPtr, id) end

---@param posX number
---@param posY number
---@param posZ number
---@param radius number
---@param colorR number
---@param colorG number
---@param colorB number
---@param intensity number
---@param invert boolean
---@param marker boolean
function DrawGlowSphere(posX, posY, posZ, radius, colorR, colorG, colorB, intensity, invert, marker) end

function DrawHudOverFadeThisFrame() end

---@param textureDict string
---@param textureName string
---@param screenX number
---@param screenY number
---@param width number
---@param height number
---@param heading number
---@param red number
---@param green number
---@param blue number
---@param alpha number
function DrawInteractiveSprite(textureDict, textureName, screenX, screenY, width, height, heading, red, green, blue, alpha) end

function DrawLight() end

---@param posX number
---@param posY number
---@param posZ number
---@param colorR number
---@param colorG number
---@param colorB number
---@param range number
---@param intensity number
function DrawLightWithRange(posX, posY, posZ, colorR, colorG, colorB, range, intensity) end

---@param x number
---@param y number
---@param z number
---@param r number
---@param g number
---@param b number
---@param range number
---@param intensity number
---@param shadow number
function DrawLightWithRangeAndShadow(x, y, z, r, g, b, range, intensity, shadow) end

---@param x number
---@param y number
---@param z number
---@param r number
---@param g number
---@param b number
---@param range number
---@param intensity number
---@param shadow number
function DrawLightWithRangeWithShadow(x, y, z, r, g, b, range, intensity, shadow) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param red number
---@param green number
---@param blue number
---@param alpha number
function DrawLine(x1, y1, z1, x2, y2, z2, red, green, blue, alpha) end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@param width number
---@param r number
---@param g number
---@param b number
---@param a number
function DrawLine_2d(x1, y1, x2, y2, width, r, g, b, a) end

---@param p0 boolean
---@param p1 boolean
function DrawLowQualityPhotoToPhone(p0, p1) end

---@param _type number
---@param posX number
---@param posY number
---@param posZ number
---@param dirX number
---@param dirY number
---@param dirZ number
---@param rotX number
---@param rotY number
---@param rotZ number
---@param scaleX number
---@param scaleY number
---@param scaleZ number
---@param red number
---@param green number
---@param blue number
---@param alpha number
---@param bobUpAndDown boolean
---@param faceCamera boolean
---@param rotationOrder number
---@param rotate boolean
---@param textureDict string
---@param textureName string
---@param drawOnEnts boolean
function DrawMarker(_type, posX, posY, posZ, dirX, dirY, dirZ, rotX, rotY, rotZ, scaleX, scaleY, scaleZ, red, green, blue, alpha, bobUpAndDown, faceCamera, rotationOrder, rotate, textureDict, textureName, drawOnEnts) end

---@param _type number
---@param posX number
---@param posY number
---@param posZ number
---@param dirX number
---@param dirY number
---@param dirZ number
---@param rotX number
---@param rotY number
---@param rotZ number
---@param scaleX number
---@param scaleY number
---@param scaleZ number
---@param red number
---@param green number
---@param blue number
---@param alpha number
---@param bobUpAndDown boolean
---@param faceCamera boolean
---@param rotationOrder number
---@param rotate boolean
---@param textureDict string
---@param textureName string
---@param drawOnEnts boolean
---@param p24 boolean
function DrawMarker_2(_type, posX, posY, posZ, dirX, dirY, dirZ, rotX, rotY, rotZ, scaleX, scaleY, scaleZ, red, green, blue, alpha, bobUpAndDown, faceCamera, rotationOrder, rotate, textureDict, textureName, drawOnEnts, p24) end

---@param isImportant boolean
---@param showInBrief boolean
---@return number
function DrawNotification(isImportant, showInBrief) end

---@param crewTypeIsPrivate boolean
---@param crewTagContainsRockstar boolean
---@param rank number
---@param hasFounderStatus boolean
---@param isImportant boolean
---@param clanHandle number
---@param r number
---@param g number
---@param b number
---@return number
---@return number
function DrawNotificationApartmentInvite(crewTypeIsPrivate, crewTagContainsRockstar, rank, hasFounderStatus, isImportant, clanHandle, r, g, b) end

---@param textureDict string
---@param textureName string
---@param rpBonus number
---@param colorOverlay number
---@param titleLabel string
---@return number
function DrawNotificationAward(textureDict, textureName, rpBonus, colorOverlay, titleLabel) end

---@param crewTypeIsPrivate boolean
---@param crewTagContainsRockstar boolean
---@param rank number
---@param isLeader boolean
---@param isImportant boolean
---@param clanHandle number
---@param gamerStr string
---@param r number
---@param g number
---@param b number
---@return number
---@return number
function DrawNotificationClanInvite(crewTypeIsPrivate, crewTagContainsRockstar, rank, isLeader, isImportant, clanHandle, gamerStr, r, g, b) end

---@param textureDict string
---@param textureName string
---@param rpBonus number
---@param colorOverlay number
---@param titleLabel string
---@return number
function DrawNotificationIcon(textureDict, textureName, rpBonus, colorOverlay, titleLabel) end

---@param _type number
---@param button string
---@param text string
---@return number
function DrawNotificationWithButton(_type, button, text) end

---@param eType number
---@param iIcon number
---@param sTitle string
---@return number
function DrawNotificationWithIcon(eType, iIcon, sTitle) end

---@param isImportant boolean
---@param showInBrief boolean
---@return number
function DrawNotification_2(isImportant, showInBrief) end

---@param isImportant boolean
---@param showInBrief boolean
---@return number
function DrawNotification_3(isImportant, showInBrief) end

---@param isImportant boolean
---@param showInBrief boolean
---@return number
function DrawNotification_4(isImportant, showInBrief) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param x3 number
---@param y3 number
---@param z3 number
---@param red number
---@param green number
---@param blue number
---@param alpha number
function DrawPoly(x1, y1, z1, x2, y2, z2, x3, y3, z3, red, green, blue, alpha) end

---@param x number
---@param y number
---@param width number
---@param height number
---@param r number
---@param g number
---@param b number
---@param a number
function DrawRect(x, y, width, height, r, g, b, a) end

---@param x number
---@param y number
---@param width number
---@param height number
---@param rotation number
---@param r number
---@param g number
---@param b number
---@param a number
function DrawRectRotated(x, y, width, height, rotation, r, g, b, a) end

---@param scaleformHandle number
---@param x number
---@param y number
---@param width number
---@param height number
---@param red number
---@param green number
---@param blue number
---@param alpha number
---@param unk number
function DrawScaleformMovie(scaleformHandle, x, y, width, height, red, green, blue, alpha, unk) end

---@param scaleform number
---@param red number
---@param green number
---@param blue number
---@param alpha number
---@param unk number
function DrawScaleformMovieFullscreen(scaleform, red, green, blue, alpha, unk) end

---@param scaleform1 number
---@param scaleform2 number
---@param red number
---@param green number
---@param blue number
---@param alpha number
function DrawScaleformMovieFullscreenMasked(scaleform1, scaleform2, red, green, blue, alpha) end

---@param scaleform number
---@param posX number
---@param posY number
---@param posZ number
---@param rotX number
---@param rotY number
---@param rotZ number
---@param p7 number
---@param sharpness number
---@param p9 number
---@param scaleX number
---@param scaleY number
---@param scaleZ number
---@param p13 number
function DrawScaleformMovie_3d(scaleform, posX, posY, posZ, rotX, rotY, rotZ, p7, sharpness, p9, scaleX, scaleY, scaleZ, p13) end

---@param scaleform number
---@param posX number
---@param posY number
---@param posZ number
---@param rotX number
---@param rotY number
---@param rotZ number
---@param p7 number
---@param p8 number
---@param p9 number
---@param scaleX number
---@param scaleY number
---@param scaleZ number
---@param p13 number
function DrawScaleformMovie_3dNonAdditive(scaleform, posX, posY, posZ, rotX, rotY, rotZ, p7, p8, p9, scaleX, scaleY, scaleZ, p13) end

---@param scaleform number
---@param posX number
---@param posY number
---@param posZ number
---@param rotX number
---@param rotY number
---@param rotZ number
---@param p7 number
---@param p8 number
---@param p9 number
---@param scaleX number
---@param scaleY number
---@param scaleZ number
---@param p13 number
function DrawScaleformMovie_3dSolid(scaleform, posX, posY, posZ, rotX, rotY, rotZ, p7, p8, p9, scaleX, scaleY, scaleZ, p13) end

---@param p0 string
---@param ped Ped
---@param p2 number
---@param posX number
---@param posY number
---@param posZ number
---@return boolean
function DrawShowroom(p0, ped, p2, posX, posY, posZ) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param r number
---@param g number
---@param b number
---@param opacity number
function DrawSphere(x, y, z, radius, r, g, b, opacity) end

---@param posX number
---@param posY number
---@param posZ number
---@param dirX number
---@param dirY number
---@param dirZ number
---@param colorR number
---@param colorG number
---@param colorB number
---@param distance number
---@param brightness number
---@param hardness number
---@param radius number
---@param falloff number
function DrawSpotLight(posX, posY, posZ, dirX, dirY, dirZ, colorR, colorG, colorB, distance, brightness, hardness, radius, falloff) end

---@param posX number
---@param posY number
---@param posZ number
---@param dirX number
---@param dirY number
---@param dirZ number
---@param colorR number
---@param colorG number
---@param colorB number
---@param distance number
---@param brightness number
---@param roundness number
---@param radius number
---@param falloff number
---@param shadowId number
function DrawSpotLightWithShadow(posX, posY, posZ, dirX, dirY, dirZ, colorR, colorG, colorB, distance, brightness, roundness, radius, falloff, shadowId) end

---@param textureDict string
---@param textureName string
---@param screenX number
---@param screenY number
---@param width number
---@param height number
---@param heading number
---@param red number
---@param green number
---@param blue number
---@param alpha number
function DrawSprite(textureDict, textureName, screenX, screenY, width, height, heading, red, green, blue, alpha) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param x3 number
---@param y3 number
---@param z3 number
---@param red number
---@param green number
---@param blue number
---@param alpha number
---@param textureDict string
---@param textureName string
---@param u1 number
---@param v1 number
---@param w1 number
---@param u2 number
---@param v2 number
---@param w2 number
---@param u3 number
---@param v3 number
---@param w3 number
function DrawSpritePoly(x1, y1, z1, x2, y2, z2, x3, y3, z3, red, green, blue, alpha, textureDict, textureName, u1, v1, w1, u2, v2, w2, u3, v3, w3) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param x3 number
---@param y3 number
---@param z3 number
---@param red1 number
---@param green1 number
---@param blue1 number
---@param alpha1 number
---@param red2 number
---@param green2 number
---@param blue2 number
---@param alpha2 number
---@param red3 number
---@param green3 number
---@param blue3 number
---@param alpha3 number
---@param textureDict string
---@param textureName string
---@param u1 number
---@param v1 number
---@param w1 number
---@param u2 number
---@param v2 number
---@param w2 number
---@param u3 number
---@param v3 number
---@param w3 number
function DrawSpritePoly_2(x1, y1, z1, x2, y2, z2, x3, y3, z3, red1, green1, blue1, alpha1, red2, green2, blue2, alpha2, red3, green3, blue3, alpha3, textureDict, textureName, u1, v1, w1, u2, v2, w2, u3, v3, w3) end

---@param textureDict string
---@param textureName string
---@param x number
---@param y number
---@param width number
---@param height number
---@param u1 number
---@param v1 number
---@param u2 number
---@param v2 number
---@param heading number
---@param red number
---@param green number
---@param blue number
---@param alpha number
function DrawSpriteUv(textureDict, textureName, x, y, width, height, u1, v1, u2, v2, heading, red, green, blue, alpha) end

---@param duration number
---@param drawImmediately boolean
function DrawSubtitleTimed(duration, drawImmediately) end

---@param x number
---@param y number
function DrawText(x, y) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param x3 number
---@param y3 number
---@param z3 number
---@param red number
---@param green number
---@param blue number
---@param alpha number
---@param textureDict string
---@param textureName string
---@param u1 number
---@param v1 number
---@param w1 number
---@param u2 number
---@param v2 number
---@param w2 number
---@param u3 number
---@param v3 number
---@param w3 number
function DrawTexturedPoly(x1, y1, z1, x2, y2, z2, x3, y3, z3, red, green, blue, alpha, textureDict, textureName, u1, v1, w1, u2, v2, w2, u3, v3, w3) end

---@param xPos number
---@param yPos number
---@param xScale number
---@param yScale number
---@param rotation number
---@param red number
---@param green number
---@param blue number
---@param alpha number
function DrawTvChannel(xPos, yPos, xScale, yScale, rotation, red, green, blue, alpha) end

---@param ped Ped
function DropAmbientProp(ped) end

---@param playerSrc string
---@param reason string
function DropPlayer(playerSrc, reason) end

---@param referenceIdentity string
---@return string
function DuplicateFunctionReference(referenceIdentity) end

---@param entity Entity
---@param groupName string
---@param fadeIn number
function DynamicMixerRelatedFn(entity, groupName, fadeIn) end

---@param vehicle Vehicle
---@param x number
---@param y number
---@param z number
function EjectJb700Roof(vehicle, x, y, z) end

---@param vehicle Vehicle
---@param avoidObstacles boolean
function EnableAircraftObstacleAvoidance(vehicle, avoidObstacles) end

---@param toggle boolean
function EnableAlienBloodVfx(toggle) end

---@param padIndex number
function EnableAllControlActions(padIndex) end

---@param cargobob number
---@param state number
function EnableCargobobHook(cargobob, state) end

---@param toggle boolean
function EnableClownBloodVfx(toggle) end

---@param padIndex number
---@param control number
---@param enable boolean
function EnableControlAction(padIndex, control, enable) end
