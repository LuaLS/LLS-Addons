---@meta

---@param sceneId number
---@param audioEvent string
---@return boolean
function PrepareSynchronizedAudioEventForScene(sceneId, audioEvent) end

---@param statHash string|Hash
---@param value number
---@param p2 number
function PresenceEventUpdatestatFloat(statHash, value, p2) end

---@param statHash string|Hash
---@param value number
---@param p2 number
function PresenceEventUpdatestatInt(statHash, value, p2) end

---@param timecycleModifierName string
function PresetInteriorAmbientCache(timecycleModifierName) end

---@param object Object
---@param p1 boolean
---@param p2 boolean
function PreventCollectionOfPortablePickup(object, p1, p2) end

---@param jsonString string
function PrintStructuredTrace(jsonString) end

---@param p2 string
---@return string
---@return number
---@return number
function ProcessCashGift(p2) end

---@param entity Entity
function ProcessEntityAttachments(entity) end

---@param scopeName string
function ProfilerEnterScope(scopeName) end

function ProfilerExitScope() end

---@return boolean
function ProfilerIsRecording() end

---@param blip Blip
function PulseBlip(blip) end

---@param scaleform number
---@param methodName string
---@return boolean
function PushScaleformMovieFunction(scaleform, methodName) end

---@param hudComponent number
---@param methodName string
---@return boolean
function PushScaleformMovieFunctionFromHudComponent(hudComponent, methodName) end

---@param functionName string
---@return boolean
function PushScaleformMovieFunctionN(functionName) end

---@param value boolean
function PushScaleformMovieFunctionParameterBool(value) end

---@param value number
function PushScaleformMovieFunctionParameterFloat(value) end

---@param value number
function PushScaleformMovieFunctionParameterInt(value) end

---@param _string string
function PushScaleformMovieFunctionParameterString(_string) end

---@param value boolean
function PushScaleformMovieMethodParameterBool(value) end

---@param _string string
function PushScaleformMovieMethodParameterButtonName(_string) end

---@param value number
function PushScaleformMovieMethodParameterFloat(value) end

---@param value number
function PushScaleformMovieMethodParameterInt(value) end

---@param _string string
function PushScaleformMovieMethodParameterString(_string) end

---@param _string string
function PushScaleformMovieMethodParameterString_2(_string) end

function PushTimecycleModifier() end

---@param p0 number
---@return number
function QueryMovieMeshSetState(p0) end

---@return boolean
function QueueMissionRepeatLoad() end

---@return boolean
function QueueMissionRepeatSave() end

---@param scanForSaving boolean
---@return boolean
function QueueOperationToCreateSortedListOfPhotos(scanForSaving) end

function QuitGame() end

---@param x number
---@param y number
---@param z number
---@return number
function RaceGalleryAddBlip(x, y, z) end

---@param toggle boolean
function RaceGalleryFullscreen(toggle) end

---@param spriteId number
function RaceGalleryNextBlipSprite(spriteId) end

---@param vehicle Vehicle
---@param instantlyRaise boolean
function RaiseConvertibleRoof(vehicle, instantlyRaise) end

---@param vehicle Vehicle
function RaiseLowerableWheels(vehicle) end

---@param vehicle Vehicle
function RaiseRetractableWheels(vehicle) end

---@param x number
---@param y number
---@param z number
---@param radius number
function RecordBrokenGlass(x, y, z, radius) end

---@param ped Ped
---@return boolean
function RefillAmmoInstantly(ped) end

function RefreshClosestOceanShoreline() end

---@param interiorID number
function RefreshInterior(interiorID) end

---@param p0 number
---@return boolean
function RefreshPlayerListStats(p0) end

function RefreshWaypoint() end

---@param factory function
function RegisterArchetypes(factory) end

---@param name string
---@return number
function RegisterBoolToSave(name) end

---@param listener function
function RegisterConsoleListener(listener) end

---@param cutsceneEntity number
---@param cutsceneEntName string
---@param p2 number
---@param modelHash string|Hash
---@param p4 number
function RegisterEntityForCutscene(cutsceneEntity, cutsceneEntName, p2, modelHash, p4) end

---@param name string
---@return number
function RegisterEnumToSave(name) end

---@param name string
---@return number
function RegisterFloatToSave(name) end

---@param fileName string
function RegisterFontFile(fileName) end

---@param fontName string
---@return number
function RegisterFontId(fontName) end

---@param ped Ped
---@param radius number
function RegisterHatedTargetsAroundPed(ped, radius) end

---@param name string
---@return number
function RegisterInt64ToSave(name) end

---@param name string
---@return number
function RegisterIntToSave(name) end

---@param commandString string
---@param description string
---@param defaultMapper string
---@param defaultParameter string
function RegisterKeyMapping(commandString, description, defaultMapper, defaultParameter) end

---@param name string
---@param p1 boolean
---@return boolean
function RegisterNamedRendertarget(name, p1) end

function RegisterNoirScreenEffectThisFrame() end

---@param callbackType string
function RegisterNuiCallbackType(callbackType) end

---@param scriptName string
---@param modelHash string|Hash
---@param p2 number
---@param activationRange number
---@param p4 number
---@param p5 number
function RegisterObjectScriptBrain(scriptName, modelHash, p2, activationRange, p4, p5) end

---@param ped Ped
---@return number
function RegisterPedheadshot(ped) end

---@param ped Ped
---@return number
function RegisterPedheadshotTransparent(ped) end

---@param ped Ped
---@return number
function RegisterPedheadshot_3(ped) end

---@param eventName string
function RegisterResourceAsEventHandler(eventName) end

---@param resourceName string
---@param fileName string
---@return string
function RegisterResourceAsset(resourceName, fileName) end

---@param factoryId string
---@param factoryFn function
function RegisterResourceBuildTaskFactory(factoryId, factoryFn) end

---@param numSections number
---@param radius number
---@param diffuseTextureName string
---@param normalMapName string
---@param distanceMappingScale number
---@param uvScaleX number
---@param uvScaleY number
---@param specularFresnel number
---@param specularFalloff number
---@param specularIntensity number
---@param bumpiness number
---@param color number
---@return number
function RegisterRopeData(numSections, radius, diffuseTextureName, normalMapName, distanceMappingScale, uvScaleX, uvScaleY, specularFresnel, specularFalloff, specularIntensity, bumpiness, color) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p5 number
---@param p6 number
---@return number
---@return number
function RegisterSaveHouse(p0, p1, p2, p3, p5, p6) end

---@param inChargeOfAudio boolean
function RegisterScriptWithAudio(inChargeOfAudio) end

---@param resourceName string
---@param fileName string
---@param cacheString string
function RegisterStreamingFileFromCache(resourceName, fileName, cacheString) end

---@param kvsKey string
function RegisterStreamingFileFromKvs(kvsKey) end

---@param registerAs string
---@param url string
function RegisterStreamingFileFromUrl(registerAs, url) end

function RegisterSynchronisedScriptSpeech() end

---@param ped Ped
---@param target number
function RegisterTarget(ped, target) end

---@param name string
---@return number
function RegisterTextLabelToSave(name) end

---@param name string
---@return number
function RegisterTextLabelToSave_2(name) end

---@param trackIndex number
---@param trackNode number
---@param newIndex number
---@param newNode number
---@param direction boolean
---@return number
function RegisterTrackJunction(trackIndex, trackNode, newIndex, newNode, direction) end

---@param scriptName string
---@param activationRange number
---@param p2 number
function RegisterWorldPointScriptBrain(scriptName, activationRange, p2) end

function ReleaseAllCommerceItemImages() end

function ReleaseAmbientAudioBank() end

---@param binkMovie number
function ReleaseBinkMovie(binkMovie) end

function ReleaseControlOfFrontend() end

function ReleaseMissionAudioBank() end

---@param movieMeshSet number
function ReleaseMovieMeshSet(movieMeshSet) end

---@param name string
---@return boolean
function ReleaseNamedRendertarget(name) end

---@param audioBank string
function ReleaseNamedScriptAudioBank(audioBank) end

---@param ped Ped
function ReleasePedPreloadPropData(ped) end

---@param ped Ped
function ReleasePedPreloadVariationData(ped) end

---@param id number
function ReleasePedheadshotImgUpload(id) end

---@param vehicle Vehicle
function ReleasePreloadMods(vehicle) end

function ReleaseScriptAudioBank() end

---@param entity Entity
function ReleaseScriptGuidFromEntity(entity) end

---@param soundId number
function ReleaseSoundId(soundId) end

function ReleaseWeaponAudio() end

function ReloadMapMenu() end

---@return boolean
function RemoteCheatDetected() end

---@param asset string
function RemoveActionModeAsset(asset) end

---@param zoneId number
---@return boolean
function RemoveAirDefenseZone(zoneId) end

function RemoveAllAirDefenseZones() end

function RemoveAllCoverBlockingAreas() end

---@param ped Ped
---@param p1 boolean
function RemoveAllPedWeapons(ped, p1) end

---@param pickupHash string|Hash
function RemoveAllPickupsOfType(pickupHash) end

---@param weaponHash string|Hash
---@param explode boolean
function RemoveAllProjectilesOfType(weaponHash, explode) end

---@param p0 boolean
function RemoveAllShockingEvents(p0) end

---@param entity Entity
function RemoveAllStickyBombsFromEntity(entity) end

---@param animDict string
function RemoveAnimDict(animDict) end

---@param animSet string
function RemoveAnimSet(animSet) end

---@param blip Blip
function RemoveBlip(blip) end

---@param clipSet string
function RemoveClipSet(clipSet) end

---@param cookie number
function RemoveConvarChangeListener(cookie) end

---@param coverpoint number
function RemoveCoverPoint(coverpoint) end

---@param p0 number
function RemoveCurrentRise(p0) end

---@param cutsceneName string
function RemoveCutFile(cutsceneName) end

function RemoveCutscene() end

---@param decal number
function RemoveDecal(decal) end

---@param obj number
function RemoveDecalsFromObject(obj) end

---@param obj number
---@param x number
---@param y number
---@param z number
function RemoveDecalsFromObjectFacing(obj, x, y, z) end

---@param vehicle Vehicle
function RemoveDecalsFromVehicle(vehicle) end

---@param x number
---@param y number
---@param z number
---@param range number
function RemoveDecalsInRange(x, y, z, range) end

---@param p0 number
function RemoveDispatchSpawnBlockingArea(p0) end

---@param doorHash string|Hash
function RemoveDoorFromSystem(doorHash) end

---@param handle number
function RemoveDryVolume(handle) end

---@param entity Entity
---@param fadeOut number
function RemoveEntityFromAudioMixGroup(entity, fadeOut) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
function RemoveForcedObject(p0, p1, p2, p3, p4) end

---@param p0 number
---@param p1 number
function RemoveFromItemset(p0, p1) end

---@param groupId number
function RemoveGroup(groupId) end

---@param configName string
function RemoveHealthConfig(configName) end

---@param iplName string
function RemoveIpl(iplName) end

function RemoveLoadingPrompt() end
