---@meta

---@param x number
---@param y number
---@param z number
---@param radius number
---@param height number
---@return number
function CreateColshapeCylinder(x, y, z, radius, height) end

---@param minZ number
---@param maxZ number
---@param points any
---@return number
function CreateColshapePolygon(minZ, maxZ, points) end

---@param x number
---@param y number
---@param z number
---@param width number
---@param depth number
---@param heading number
---@return number
function CreateColshapeRectangle(x, y, z, width, depth, heading) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@return number
function CreateColshapeSphere(x, y, z, radius) end

---@param xMin number
---@param yMin number
---@param zMin number
---@param xMax number
---@param yMax number
---@param zMax number
---@return number
function CreateDryVolume(xMin, yMin, zMin, xMax, yMax, zMax) end

---@param url string
---@param width number
---@param height number
---@return number
function CreateDui(url, width, height) end

---@param ped Ped
---@param username string
---@param crewIsPrivate boolean
---@param crewIsRockstar boolean
---@param crewName string
---@param crewRank number
---@return number
function CreateFakeMpGamerTag(ped, username, crewIsPrivate, crewIsRockstar, crewName, crewRank) end

---@param x number
---@param y number
---@param z number
---@param p3 number
---@param modelHash string|Hash
---@param p5 boolean
function CreateForcedObject(x, y, z, p3, modelHash, p5) end

---@param unused number
---@return number
function CreateGroup(unused) end

---@param dispatchService number
---@param x number
---@param y number
---@param z number
---@param numUnits number
---@param radius number
---@param outIncidentID? number
---@return boolean
---@return number
function CreateIncident(dispatchService, x, y, z, numUnits, radius, outIncidentID) end

---@param dispatchService number
---@param ped Ped
---@param numUnits number
---@param radius number
---@param outIncidentID? number
---@return boolean
---@return number
function CreateIncidentWithEntity(dispatchService, ped, numUnits, radius, outIncidentID) end

---@param distri boolean
---@return number
function CreateItemset(distri) end

function CreateLightningThunder() end

---@param variation number
---@param x number
---@param y number
---@param z number
---@param direction boolean
---@return number
function CreateMissionTrain(variation, x, y, z, direction) end

---@param phoneType number
function CreateMobilePhone(phoneType) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param model string|Hash
---@param surviveMapReload boolean
function CreateModelHide(x, y, z, radius, model, surviveMapReload) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param model string|Hash
---@param surviveMapReload boolean
function CreateModelHideExcludingScriptObjects(x, y, z, radius, model, surviveMapReload) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param originalModel string|Hash
---@param newModel string|Hash
---@param bSurviveMapReload boolean
function CreateModelSwap(x, y, z, radius, originalModel, newModel, bSurviveMapReload) end

---@param x number
---@param y number
---@param z number
---@param value number
---@param amount number
---@param model string|Hash
function CreateMoneyPickups(x, y, z, value, amount, model) end

---@param ped Ped
---@param username string
---@param crewIsPrivate boolean
---@param crewIsRockstar boolean
---@param crewName string
---@param crewRank number
---@return number
function CreateMpGamerTag(ped, username, crewIsPrivate, crewIsRockstar, crewName, crewRank) end

---@param player Player
---@param username string
---@param crewIsPrivate boolean
---@param crewIsRockstar boolean
---@param crewName string
---@param crewRank number
---@param crewR number
---@param crewG number
---@param crewB number
function CreateMpGamerTagColor(player, username, crewIsPrivate, crewIsRockstar, crewName, crewRank, crewR, crewG, crewB) end

---@param player Player
---@param username string
---@param crewIsPrivate boolean
---@param crewIsRockstar boolean
---@param crewName string
---@param crewRank number
---@param crewR number
---@param crewG number
---@param crewB number
function CreateMpGamerTagForNetPlayer(player, username, crewIsPrivate, crewIsRockstar, crewName, crewRank, crewR, crewG, crewB) end

---@param player Player
---@param username string
---@param crewIsPrivate boolean
---@param crewIsRockstar boolean
---@param crewName string
---@param crewRank number
---@param crewR number
---@param crewG number
---@param crewB number
function CreateMpGamerTagWithCrewColor(player, username, crewIsPrivate, crewIsRockstar, crewName, crewRank, crewR, crewG, crewB) end

function CreateNewScriptedConversation() end

---@param startImmediately boolean
---@param messageId number
function CreateNmMessage(startImmediately, messageId) end

---@param pickupHash number
---@param posX number
---@param posY number
---@param posZ number
---@param flags number
---@param value number
---@param modelHash number
---@param p7 boolean
---@param p8 boolean
---@return number
function CreateNonNetworkedAmbientPickup(pickupHash, posX, posY, posZ, flags, value, modelHash, p7, p8) end

---@param pickupHash string|Hash
---@param x number
---@param y number
---@param z number
---@param placeOnGround boolean
---@param modelHash string|Hash
---@return number
function CreateNonNetworkedPortablePickup(pickupHash, x, y, z, placeOnGround, modelHash) end

---@param modelHash string|Hash
---@param x number
---@param y number
---@param z number
---@param isNetwork boolean
---@param netMissionEntity boolean
---@param doorFlag boolean
---@return Object
function CreateObject(modelHash, x, y, z, isNetwork, netMissionEntity, doorFlag) end

---@param modelHash string|Hash
---@param x number
---@param y number
---@param z number
---@param isNetwork boolean
---@param netMissionEntity boolean
---@param doorFlag boolean
---@return Object
function CreateObjectNoOffset(modelHash, x, y, z, isNetwork, netMissionEntity, doorFlag) end

---@param ped Ped
---@param p1 boolean
---@param p2 boolean
---@return number
function CreateParachuteBagObject(ped, p1, p2) end

---@param ped Ped
---@param p1 boolean
---@param p2 boolean
---@return number
function CreateParachuteObject(ped, p1, p2) end

function CreatePatrolRoute() end

---@param pedType number
---@param modelHash string|Hash
---@param x number
---@param y number
---@param z number
---@param heading number
---@param isNetwork boolean
---@param bScriptHostPed boolean
---@return Ped
function CreatePed(pedType, modelHash, x, y, z, heading, isNetwork, bScriptHostPed) end

---@param vehicle Vehicle
---@param pedType number
---@param modelHash string|Hash
---@param seat number
---@param isNetwork boolean
---@param bScriptHostPed boolean
---@return Ped
function CreatePedInsideVehicle(vehicle, pedType, modelHash, seat, isNetwork, bScriptHostPed) end

---@param cargobob number
---@param state number
function CreatePickUpRopeForCargobob(cargobob, state) end

---@param pickupHash string|Hash
---@param posX number
---@param posY number
---@param posZ number
---@param p4 number
---@param value number
---@param p6 boolean
---@param modelHash string|Hash
---@return Pickup
function CreatePickup(pickupHash, posX, posY, posZ, p4, value, p6, modelHash) end

---@param pickupHash string|Hash
---@param posX number
---@param posY number
---@param posZ number
---@param rotX number
---@param rotY number
---@param rotZ number
---@param flag number
---@param amount number
---@param p9 number
---@param p10 boolean
---@param modelHash string|Hash
---@return Pickup
function CreatePickupRotate(pickupHash, posX, posY, posZ, rotX, rotY, rotZ, flag, amount, p9, p10, modelHash) end

---@param pickupHash string|Hash
---@param x number
---@param y number
---@param z number
---@param placeOnGround boolean
---@param modelHash string|Hash
---@return number
function CreatePortablePickup(pickupHash, x, y, z, placeOnGround, modelHash) end

---@param pickupHash string|Hash
---@param x number
---@param y number
---@param z number
---@param placeOnGround boolean
---@param modelHash string|Hash
---@return number
function CreatePortablePickup_2(pickupHash, x, y, z, placeOnGround, modelHash) end

---@param posX number
---@param posY number
---@param posZ number
---@return number
function CreateRandomPed(posX, posY, posZ) end

---@param vehicle Vehicle
---@param returnHandle boolean
---@return number
function CreateRandomPedAsDriver(vehicle, returnHandle) end

---@param txd number
---@param txn string
---@param width number
---@param height number
---@return number
function CreateRuntimeTexture(txd, txn, width, height) end

---@param txd number
---@param txn string
---@param duiHandle string
---@return number
function CreateRuntimeTextureFromDuiHandle(txd, txn, duiHandle) end

---@param txd number
---@param txn string
---@param fileName string
---@return number
function CreateRuntimeTextureFromImage(txd, txn, fileName) end

---@param name string
---@return number
function CreateRuntimeTxd(name) end

---@param x number
---@param y number
---@param z number
---@param heading number
---@param p4 number
---@param p5 number
---@param modelHash string|Hash
---@param p7 number
---@param p8 number
---@param p9 number
---@param p10 number
---@param p11 boolean
---@param p12 boolean
---@param p13 boolean
---@param p14 boolean
---@param p15 boolean
---@param p16 number
---@return number
function CreateScriptVehicleGenerator(x, y, z, heading, p4, p5, modelHash, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16) end

---@param x number
---@param y number
---@param z number
---@param roll number
---@param pitch number
---@param yaw number
---@param p6 number
---@return number
function CreateSynchronizedScene(x, y, z, roll, pitch, yaw, p6) end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param object string|Hash
---@return number
function CreateSynchronizedScene_2(x, y, z, radius, object) end

---@param modifierName string
---@return number
function CreateTimecycleModifier(modifierName) end

---@return number
function CreateTrackedPoint() end

---@param modelHash string|Hash
---@param x number
---@param y number
---@param z number
---@param heading number
---@param isNetwork boolean
---@param netMissionEntity boolean
---@return Vehicle
function CreateVehicle(modelHash, x, y, z, heading, isNetwork, netMissionEntity) end

---@param modelHash string|Hash
---@param _type string
---@param x number
---@param y number
---@param z number
---@param heading number
---@return Vehicle
function CreateVehicleServerSetter(modelHash, _type, x, y, z, heading) end

---@param weaponHash string|Hash
---@param ammoCount number
---@param x number
---@param y number
---@param z number
---@param bCreateDefaultComponents boolean
---@param scale number
---@param customModelHash number
---@return number
function CreateWeaponObject(weaponHash, ammoCount, x, y, z, bCreateDefaultComponents, scale, customModelHash) end

---@param p0 number
function CustomMenuCoordinates(p0) end

---@param value boolean
---@return number
function DataarrayAddBool(value) end

---@param arrayData number
---@return number
---@return number
function DataarrayAddDict(arrayData) end

---@param value number
---@return number
function DataarrayAddFloat(value) end

---@param value number
---@return number
function DataarrayAddInt(value) end

---@param value string
---@return number
function DataarrayAddString(value) end

---@param valueX number
---@param valueY number
---@param valueZ number
---@return number
function DataarrayAddVector(valueX, valueY, valueZ) end

---@param arrayIndex number
---@return boolean
---@return number
function DataarrayGetBool(arrayIndex) end

---@param arrayData number
---@return number
---@return number
function DataarrayGetCount(arrayData) end

---@param arrayIndex number
---@return number
---@return number
function DataarrayGetDict(arrayIndex) end

---@param arrayIndex number
---@return number
---@return number
function DataarrayGetFloat(arrayIndex) end

---@param arrayIndex number
---@return number
---@return number
function DataarrayGetInt(arrayIndex) end

---@param arrayIndex number
---@return string
---@return number
function DataarrayGetString(arrayIndex) end

---@param arrayIndex number
---@return number
---@return number
function DataarrayGetType(arrayIndex) end

---@param arrayIndex number
---@return vector3
---@return number
function DataarrayGetVector(arrayIndex) end

---@param key string
---@return number
---@return number
function DatadictCreateArray(key) end

---@param key string
---@return number
---@return number
function DatadictCreateDict(key) end

---@param key string
---@return number
---@return number
function DatadictGetArray(key) end

---@param key string
---@return boolean
---@return number
function DatadictGetBool(key) end

---@param key string
---@return number
---@return number
function DatadictGetDict(key) end

---@param key string
---@return number
---@return number
function DatadictGetFloat(key) end

---@param key string
---@return number
---@return number
function DatadictGetInt(key) end

---@param key string
---@return string
---@return number
function DatadictGetString(key) end

---@param key string
---@return number
---@return number
function DatadictGetType(key) end

---@param key string
---@return vector3
---@return number
function DatadictGetVector(key) end

---@param key string
---@param value boolean
---@return number
function DatadictSetBool(key, value) end

---@param key string
---@param value number
---@return number
function DatadictSetFloat(key, value) end

---@param key string
---@param value number
---@return number
function DatadictSetInt(key, value) end

---@param key string
---@param value string
---@return number
function DatadictSetString(key, value) end

---@param key string
---@param valueX number
---@param valueY number
---@param valueZ number
---@return number
function DatadictSetVector(key, valueX, valueY, valueZ) end

function DatafileClearWatchList() end

function DatafileCreate() end

function DatafileDelete() end

---@param p0 number
---@return boolean
function DatafileDeleteRequestedFile(p0) end

function DatafileFlushMissionHeader() end

---@return string
function DatafileGetFileDict() end

---@param p0 number
---@return boolean
function DatafileHasLoadedFileData(p0) end

---@param p0 number
---@return boolean
function DatafileHasValidFileData(p0) end

---@return boolean
function DatafileIsSavePending() end

---@param index number
---@return boolean
function DatafileIsValidRequestId(index) end

---@param filename string
---@return boolean
function DatafileLoadOfflineUgc(filename) end

---@param p0 number
---@return boolean
function DatafileSelectActiveFile(p0) end

---@param p0 number
---@return boolean
function DatafileSelectCreatorStats(p0) end

---@param p0 number
---@return boolean
function DatafileSelectUgcData(p0) end

---@param p0 number
---@return boolean
function DatafileSelectUgcPlayerData(p0) end

---@param p0 number
---@param p1 boolean
---@return boolean
function DatafileSelectUgcStats(p0, p1) end

---@param filename string
---@return boolean
function DatafileStartSaveToCloud(filename) end

function DatafileStoreMissionHeader() end

---@return boolean
---@return boolean
function DatafileUpdateSaveToCloud() end

---@param id number
function DatafileWatchRequestId(id) end

---@param mode string
function DeactivateAudioSlowmoMode(mode) end

---@param interior number
---@param entitySetName string
function DeactivateInteriorEntitySet(interior, entitySetName) end

---@param entity Entity
---@param propertyName string
---@return boolean
function DecorExistOn(entity, propertyName) end

---@param entity Entity
---@param propertyName string
---@return boolean
function DecorGetBool(entity, propertyName) end

---@param entity Entity
---@param propertyName string
---@return number
function DecorGetFloat(entity, propertyName) end

---@param entity Entity
---@param propertyName string
---@return number
function DecorGetInt(entity, propertyName) end

---@param propertyName string
---@param _type number
---@return boolean
function DecorIsRegisteredAsType(propertyName, _type) end

---@param propertyName string
---@param _type number
function DecorRegister(propertyName, _type) end

function DecorRegisterLock() end

---@param entity Entity
---@param propertyName string
---@return boolean
function DecorRemove(entity, propertyName) end

---@param entity Entity
---@param propertyName string
---@param value boolean
---@return boolean
function DecorSetBool(entity, propertyName, value) end

---@param entity Entity
---@param propertyName string
---@param value number
---@return boolean
function DecorSetFloat(entity, propertyName, value) end

---@param entity Entity
---@param propertyName string
---@param value number
---@return boolean
function DecorSetInt(entity, propertyName, value) end

---@param entity Entity
---@param propertyName string
---@param timestamp number
---@return boolean
function DecorSetTime(entity, propertyName, timestamp) end

function DeleteAllTrains() end

---@param checkpoint number
function DeleteCheckpoint(checkpoint) end

---@param ropeId number
function DeleteChildRope(ropeId) end

---@param colShapeId number
function DeleteColshape(colShapeId) end

---@param entity Entity
function DeleteEntity(entity) end

---@param referenceIdentity string
function DeleteFunctionReference(referenceIdentity) end

---@param incidentId number
function DeleteIncident(incidentId) end

---@param train number
function DeleteMissionTrain(train) end

---@param object Object
function DeleteObject(object) end

---@param patrolRoute string
function DeletePatrolRoute(patrolRoute) end

---@param ped Ped
function DeletePed(ped) end
