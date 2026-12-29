---@meta

function HideHelpTextThisFrame() end

function HideHudAndRadarThisFrame() end

---@param id number
function HideHudComponentThisFrame(id) end

function HideHudNotificationsThisFrame() end

function HideLoadingOnFadeThisFrame() end

---@param mapObjectHash string|Hash
function HideMapObjectThisFrame(mapObjectHash) end

function HideMinimapExteriorMapThisFrame() end

function HideMinimapInteriorMapThisFrame() end

---@param blip Blip
function HideNumberOnBlip(blip) end

---@param ped Ped
---@param p1 number
---@param p2 boolean
function HidePedBloodDamageByZone(ped, p1, p2) end

---@param ped Ped
---@param toggle boolean
function HidePedWeaponForScriptedCutscene(ped, toggle) end

---@param pickup Pickup
---@param toggle boolean
function HidePickup(pickup, toggle) end

---@param pickup Pickup
---@param toggle boolean
function HidePortablePickupWhenDetached(pickup, toggle) end

---@param id number
function HideScriptedHudComponentThisFrame(id) end

---@param ped Ped
---@param toggle boolean
function HideSpecialAbilityLockonOperation(ped, toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function HideVehicleTombstone(vehicle, toggle) end

---@param x number
---@param y number
---@param z number
---@param colorIndex number
function HighlightPlacementCoords(x, y, z, colorIndex) end

---@param bankName string
---@param bOverNetwork boolean
---@return boolean
function HintAmbientAudioBank(bankName, bOverNetwork) end

---@param bankName string
---@param bOverNetwork boolean
---@param playerBits number
---@return boolean
function HintMissionAudioBank(bankName, bOverNetwork, playerBits) end

---@param bankName string
---@param bOverNetwork boolean
---@return boolean
function HintScriptAudioBank(bankName, bOverNetwork) end

---@param p0 number
---@param p1 number
function HiredLimo(p0, p1) end

function HudDisplayLoadingScreenTips() end

---@param show boolean
function HudForceWeaponWheel(show) end

---@param weaponHash string|Hash
function HudSetWeaponWheelTopSlot(weaponHash) end

---@return number
function HudWeaponWheelGetSelectedHash() end

---@param weaponTypeIndex number
---@return number
function HudWeaponWheelGetSlotHash(weaponTypeIndex) end

---@param toggle boolean
function HudWeaponWheelIgnoreControlInput(toggle) end

function HudWeaponWheelIgnoreSelection() end

---@param weaponHash string|Hash
function HudWeaponWheelSetSlotHash(weaponHash) end

function IgnoreMenuPreferenceForBonnetCameraThisUpdate() end

---@param toggle boolean
function IgnoreNextRestart(toggle) end

function InitCreatorBudget() end

---@param outComponent number
function InitShopPedComponent(outComponent) end

---@param outProp number
function InitShopPedProp(outProp) end

---@param audioName string
---@param entity Entity
function InitSynchSceneAudioWithEntity(audioName, entity) end

---@param audioName string
---@param x number
---@param y number
---@param z number
function InitSynchSceneAudioWithPosition(audioName, x, y, z) end

function InstantlyFillPedPopulation() end

function InstantlyFillVehiclePopulation() end

---@param value number
---@return number
function IntToParticipantindex(value) end

---@param value number
---@return number
function IntToPlayerindex(value) end

---@param camera number
---@param camPosX number
---@param camPosY number
---@param camPosZ number
---@param camRotX number
---@param camRotY number
---@param camRotZ number
---@param fov number
---@param duration number
---@param posCurveType number
---@param rotCurveType number
---@param rotOrder number
---@param fovCurveType number
function InterpolateCamWithParams(camera, camPosX, camPosY, camPosZ, camRotX, camRotY, camRotZ, fov, duration, posCurveType, rotCurveType, rotOrder, fovCurveType) end

---@param interrupterPed number
---@param context string
---@param voiceName string
function InterruptConversation(interrupterPed, context, voiceName) end

---@param interrupterPed number
---@param context string
---@param voiceName string
function InterruptConversationAndPause(interrupterPed, context, voiceName) end

function InvalidateIdleCam() end

function InvalidateVehicleIdleCam() end

---@param object string
---@return boolean
function IsAceAllowed(object) end

---@param ped Ped
---@param toggle boolean
function IsAiBlipAlwaysShown(ped, toggle) end

---@return boolean
function IsAimCamActive() end

---@return boolean
function IsAimCamThirdPersonActive() end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param SphereIndex? number
---@return boolean
---@return number
function IsAirDefenseZoneInsideSphere(x, y, z, radius, SphereIndex) end

---@param alarmName string
---@return boolean
function IsAlarmPlaying(alarmName) end

---@return boolean
function IsAllowedIndependentCameraModes() end

---@param ped Ped
---@return boolean
function IsAmbientSpeechDisabled(ped) end

---@param ped Ped
---@return boolean
function IsAmbientSpeechPlaying(ped) end

---@param ambientZone string
---@return boolean
function IsAmbientZoneEnabled(ambientZone) end

---@param handle number
---@return boolean
function IsAnEntity(handle) end

---@param pedHandle number
---@return boolean
function IsAnimalVocalizationPlaying(pedHandle) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param SphereIndex? number
---@return boolean
---@return number
function IsAnyAirDefenseZoneInsideSphere(x, y, z, radius, SphereIndex) end

---@param vehicle Vehicle
---@return boolean
function IsAnyEntityAttachedToHandlerFrame(vehicle) end

---@param garageHash string|Hash
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
---@param p4 number
---@return boolean
function IsAnyEntityEntirelyInsideGarage(garageHash, p1, p2, p3, p4) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param radius number
---@return boolean
function IsAnyHostilePedNearPoint(ped, x, y, z, radius) end

---@param x number
---@param y number
---@param z number
---@param range number
---@param p4 boolean
---@return boolean
function IsAnyObjectNearPoint(x, y, z, range, p4) end

---@param vehicle Vehicle
---@return boolean
function IsAnyPassengerRappelingFromVehicle(vehicle) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@return boolean
function IsAnyPedNearPoint(x, y, z, radius) end

---@param vehicle Vehicle
---@return boolean
function IsAnyPedRappellingFromHeli(vehicle) end

---@param minX number
---@param minY number
---@param minZ number
---@param maxX number
---@param maxY number
---@param maxZ number
---@param bHighlightArea boolean
---@param bDo3DCheck boolean
---@return boolean
function IsAnyPedShootingInArea(minX, minY, minZ, maxX, maxY, maxZ, bHighlightArea, bDo3DCheck) end

---@return boolean
function IsAnyPositionalSpeechPlaying() end

---@param ped Ped
---@return boolean
function IsAnySpeechPlaying(ped) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@return boolean
function IsAnyVehicleNearPoint(x, y, z, radius) end

---@param vehicle Vehicle
---@return boolean
function IsAnyVehicleSeatEmpty(vehicle) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 boolean
---@param p7 boolean
---@param p8 boolean
---@param p9 boolean
---@param p10 boolean
---@param p11 number
---@param p12 boolean
---@return boolean
function IsAreaOccupied(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12) end

---@param scene string
---@return boolean
function IsAudioSceneActive(scene) end

---@return boolean
function IsAussieVersion() end

---@return boolean
function IsAutoSaveInProgress() end

---@param vehicle Vehicle
---@return boolean
function IsBigVehicle(vehicle) end

---@return boolean
function IsBigmapActive() end

---@return boolean
function IsBigmapFull() end

---@param address number
---@param offset number
---@return boolean
function IsBitSet(address, offset) end

---@param blip Blip
---@return boolean
function IsBlipFlashing(blip) end

---@param blip Blip
---@return boolean
function IsBlipOnMinimap(blip) end

---@param blip Blip
---@return boolean
function IsBlipShortRange(blip) end

---@param boat number
---@return boolean
function IsBoatAnchored(boat) end

---@param vehicle Vehicle
---@return boolean
function IsBoatAnchoredAndFrozen(vehicle) end

---@param vehicle Vehicle
---@return boolean
function IsBoatWrecked(vehicle) end

---@return boolean
function IsBonnetCinematicCamRendering() end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param width number
---@param ownedByPlayer boolean
---@return boolean
function IsBulletInAngledArea(x1, y1, z1, x2, y2, z2, width, ownedByPlayer) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param ownedByPlayer boolean
---@return boolean
function IsBulletInArea(x, y, z, radius, ownedByPlayer) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param ownedByPlayer boolean
---@return boolean
function IsBulletInBox(x1, y1, z1, x2, y2, z2, ownedByPlayer) end

---@param cam Cam
---@return boolean
function IsCamActive(cam) end

---@param cam Cam
---@return boolean
function IsCamInterpolating(cam) end

---@param cam Cam
---@param animName string
---@param animDictionary string
---@return boolean
function IsCamPlayingAnim(cam, animName, animDictionary) end

---@param cam Cam
---@return boolean
function IsCamRendering(cam) end

---@param cam Cam
---@return boolean
function IsCamShaking(cam) end

---@param p0 number
---@return boolean
function IsCamSplinePaused(p0) end

---@param cargobob number
---@return boolean
function IsCargobobHookActive(cargobob) end

---@param cargobob number
---@return boolean
function IsCargobobMagnetActive(cargobob) end

---@return boolean
function IsCinematicCamActive() end

---@return boolean
function IsCinematicCamInputActive() end

---@return boolean
function IsCinematicCamRendering() end

---@return boolean
function IsCinematicCamShaking() end

---@return boolean
function IsCinematicIdleCamRendering() end

---@param p0 number
---@return boolean
function IsCinematicShotActive(p0) end

---@param x number
---@param y number
---@param z number
---@return boolean
function IsCollisionMarkedOutside(x, y, z) end

---@param colShapeId number
---@return boolean
function IsColshapeCircle(colShapeId) end

---@param colShapeId number
---@return boolean
function IsColshapeCuboid(colShapeId) end

---@param colShapeId number
---@return boolean
function IsColshapeCylinder(colShapeId) end

---@param colShapeId number
---@param entityType number
---@return boolean
function IsColshapeEntityTypeSet(colShapeId, entityType) end

---@param colShapeId number
---@return boolean
function IsColshapePolygon(colShapeId) end

---@param colShapeId number
---@return boolean
function IsColshapeRectangle(colShapeId) end

---@param colShapeId number
---@return boolean
function IsColshapeSphere(colShapeId) end

---@return boolean
function IsCommandLineBenchmarkValueSet() end

---@return boolean
function IsCommerceDataValid() end

---@return boolean
function IsCommerceStoreOpen() end

---@param itemHash string|Hash
---@return boolean
function IsContentItemLocked(itemHash) end

---@param padIndex number
---@param control number
---@return boolean
function IsControlEnabled(padIndex, control) end

---@param padIndex number
---@param control number
---@return boolean
function IsControlJustPressed(padIndex, control) end

---@param padIndex number
---@param control number
---@return boolean
function IsControlJustReleased(padIndex, control) end

---@param padIndex number
---@param control number
---@return boolean
function IsControlPressed(padIndex, control) end

---@param padIndex number
---@param control number
---@return boolean
function IsControlReleased(padIndex, control) end

---@param ped Ped
---@return boolean
function IsConversationPedDead(ped) end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@return boolean
function IsCopPedInArea_3d(x1, y1, z1, x2, y2, z2) end

---@param x1 number
---@param x2 number
---@param y1 number
---@param y2 number
---@param z1 number
---@param z2 number
---@return boolean
function IsCopVehicleInArea_3d(x1, x2, y1, y2, z1, z2) end

---@return boolean
function IsCutsceneActive() end

---@param flag number
---@return boolean
function IsCutscenePlaybackFlagSet(flag) end

---@return boolean
function IsCutscenePlaying() end

---@param netID number
---@return boolean
function IsDamageTrackerActiveOnNetworkId(netID) end

---@param player Player
---@return boolean
function IsDamageTrackerActiveOnPlayer(player) end

---@param decal number
---@return boolean
function IsDecalAlive(decal) end
