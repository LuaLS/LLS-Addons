---@meta

---@param ped Ped
---@return boolean
function IsMoveBlendRatioSprinting(ped) end

---@param ped Ped
---@return boolean
function IsMoveBlendRatioStill(ped) end

---@param ped Ped
---@return boolean
function IsMoveBlendRatioWalking(ped) end

---@param gamerTagId number
---@return boolean
function IsMpGamerTagActive(gamerTagId) end

---@param gamerTagId number
---@return boolean
function IsMpGamerTagFree(gamerTagId) end

---@return boolean
function IsMpGamerTagMovieActive() end

---@return boolean
function IsMultiplayerChatActive() end

---@return boolean
function IsMusicOneshotPlaying() end

---@param modelHash string|Hash
---@return boolean
function IsNamedRendertargetLinked(modelHash) end

---@param name string
---@return boolean
function IsNamedRendertargetRegistered(name) end

---@return number
function IsNavigatingMenuContent() end

---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@return boolean
function IsNavmeshLoadedInArea(x1, y1, z1, x2, y2, z2) end

---@return boolean
function IsNavmeshRequiredRegionOwnedByAnyThread() end

---@param netId number
---@return boolean
function IsNetworkIdOwnedByParticipant(netId) end

---@return boolean
function IsNetworkLoadingScene() end

---@param x number
---@param y number
---@param z number
function IsNetworkVehicleBeenDamagedByAnyObject(x, y, z) end

---@return boolean
function IsNewLoadSceneActive() end

---@return boolean
function IsNewLoadSceneLoaded() end

---@param weatherType string
---@return boolean
function IsNextWeatherType(weatherType) end

---@return boolean
function IsNightvisionActive() end

---@return boolean
function IsNightvisionInactive() end

---@param vehicle Vehicle
---@return boolean
function IsNitrousActive(vehicle) end

---@return boolean
function IsNuiFocusKeepingInput() end

---@return boolean
function IsNuiFocused() end

---@param object Object
---@return boolean
function IsObjectAPickup(object) end

---@param object Object
---@return boolean
function IsObjectAPortablePickup(object) end

---@param garageHash string|Hash
---@param entity Entity
---@param p2 number
---@param p3 number
---@return boolean
function IsObjectEntirelyInsideGarage(garageHash, entity, p2, p3) end

---@param objectHash string|Hash
---@param x number
---@param y number
---@param z number
---@param range number
---@return boolean
function IsObjectNearPoint(objectHash, x, y, z, range) end

---@param garageHash string|Hash
---@param entity Entity
---@param p2 number
---@return boolean
function IsObjectPartiallyInsideGarage(garageHash, entity, p2) end

---@param object Object
---@return boolean
function IsObjectVisible(object) end

---@param object Object
---@return boolean
function IsObjectWithinBrainActivationRange(object) end

---@return boolean
function IsOnlinePoliciesMenuActive() end

---@return boolean
function IsOrbisVersion() end

---@param itemHash string|Hash
---@return boolean
function IsOutfitEmpty(itemHash) end

---@return number
function IsParticleFxDelayedBlink() end

---@return boolean
function IsPauseMenuActive() end

---@return boolean
function IsPauseMenuRestarting() end

---@return boolean
function IsPausemapInInteriorMode() end

---@return boolean
function IsPcVersion() end

---@param ped Ped
---@return boolean
function IsPedAPlayer(ped) end

---@param ped Ped
---@return boolean
function IsPedActiveInScenario(ped) end

---@param ped Ped
---@return boolean
function IsPedAimingFromCover(ped) end

---@param ped Ped
---@param typeFlags number
---@return boolean
function IsPedArmed(ped, typeFlags) end

---@param ped Ped
---@return boolean
function IsPedBeingArrested(ped) end

---@param ped Ped
---@return boolean
function IsPedBeingJacked(ped) end

---@param ped Ped
---@return boolean
function IsPedBeingStealthKilled(ped) end

---@param ped Ped
---@param p1 number
---@return boolean
function IsPedBeingStunned(ped, p1) end

---@param colorID number
---@return boolean
function IsPedBlushColorValid(colorID) end

---@param colorId number
---@return boolean
function IsPedBlushColorValid_2(colorId) end

---@param colorID number
---@return boolean
function IsPedBodyBlemishValid(colorID) end

---@param ped Ped
---@return boolean
function IsPedClimbing(ped) end

---@param ped Ped
---@param componentId number
---@param collection string
---@param drawableId number
---@return boolean
function IsPedCollectionComponentVariationGen9Exclusive(ped, componentId, collection, drawableId) end

---@param ped Ped
---@param componentId number
---@param collection string
---@param drawableId number
---@param textureId number
---@return boolean
function IsPedCollectionComponentVariationValid(ped, componentId, collection, drawableId, textureId) end

---@param ped Ped
---@param componentId number
---@param drawableId number
---@return boolean
function IsPedComponentVariationGen9Exclusive(ped, componentId, drawableId) end

---@param ped Ped
---@param componentId number
---@param drawableId number
---@param textureId number
---@return boolean
function IsPedComponentVariationValid(ped, componentId, drawableId, textureId) end

---@param ped Ped
---@return boolean
function IsPedCuffed(ped) end

---@param ped Ped
---@return boolean
function IsPedCurrentWeaponSilenced(ped) end

---@param ped Ped
---@param checkMeleeDeathFlags boolean
---@return boolean
function IsPedDeadOrDying(ped, checkMeleeDeathFlags) end

---@param ped Ped
---@param p1 boolean
---@return boolean
function IsPedDefensiveAreaActive(ped, p1) end

---@param ped Ped
---@return boolean
function IsPedDiving(ped) end

---@param ped Ped
---@return boolean
function IsPedDoingBeastJump(ped) end

---@param ped Ped
---@return boolean
function IsPedDoingDriveby(ped) end

---@param ped Ped
---@return boolean
function IsPedDucking(ped) end

---@param ped Ped
---@param evadingEntity? number
---@return boolean
---@return number
function IsPedEvasiveDiving(ped, evadingEntity) end

---@param ped Ped
---@param vehicle Vehicle
---@param outIndex? number
---@return boolean
---@return number
function IsPedExclusiveDriverOfVehicle(ped, vehicle, outIndex) end

---@param ped Ped
---@param otherPed number
---@param angle number
---@return boolean
function IsPedFacingPed(ped, otherPed, angle) end

---@param ped Ped
---@return boolean
function IsPedFalling(ped) end

---@param ped Ped
---@return boolean
function IsPedFatallyInjured(ped) end

---@param ped Ped
---@return boolean
function IsPedFleeing(ped) end

---@param ped Ped
---@return boolean
function IsPedGettingIntoAVehicle(ped) end

---@param ped Ped
---@return boolean
function IsPedGettingUp(ped) end

---@param ped Ped
---@return boolean
function IsPedGoingIntoCover(ped) end

---@param ped Ped
---@param groupId number
---@return boolean
function IsPedGroupMember(ped, groupId) end

---@param colorID number
---@return boolean
function IsPedHairColorValid(colorID) end

---@param colorId number
---@return boolean
function IsPedHairColorValid_2(colorId) end

---@param ped Ped
---@return boolean
function IsPedHandcuffed(ped) end

---@param ped Ped
---@return boolean
function IsPedHangingOnToVehicle(ped) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param p4 number
---@return boolean
function IsPedHeadingTowardsPosition(ped, x, y, z, p4) end

---@param ped Ped
---@param entity Entity
---@return boolean
function IsPedHeadtrackingEntity(ped, entity) end

---@param ped1 number
---@param ped2 number
---@return boolean
function IsPedHeadtrackingPed(ped1, ped2) end

---@param ped Ped
---@return boolean
function IsPedHelmetUnk(ped) end

---@param ped Ped
---@return boolean
function IsPedHuman(ped) end

---@param ped Ped
---@return boolean
function IsPedHurt(ped) end

---@param ped Ped
---@return boolean
function IsPedInAnyBoat(ped) end

---@param ped Ped
---@return boolean
function IsPedInAnyHeli(ped) end

---@param ped Ped
---@return boolean
function IsPedInAnyPlane(ped) end

---@param ped Ped
---@return boolean
function IsPedInAnyPoliceVehicle(ped) end

---@param ped Ped
---@return boolean
function IsPedInAnySub(ped) end

---@param ped Ped
---@return boolean
function IsPedInAnyTaxi(ped) end

---@param ped Ped
---@return boolean
function IsPedInAnyTrain(ped) end

---@overload fun(ped: Ped): boolean
---@param ped Ped
---@param atGetIn boolean
---@return boolean
function IsPedInAnyVehicle(ped, atGetIn) end

---@param ped Ped
---@param target number
---@return boolean
function IsPedInCombat(ped, target) end

---@param ped Ped
---@param exceptUseWeapon boolean
---@return boolean
function IsPedInCover(ped, exceptUseWeapon) end

---@param ped Ped
---@return boolean
function IsPedInCoverFacingLeft(ped) end

---@param ped Ped
---@return boolean
function IsPedInCurrentConversation(ped) end

---@param ped Ped
---@return boolean
function IsPedInFlyingVehicle(ped) end

---@param ped Ped
---@return boolean
function IsPedInGroup(ped) end

---@param ped Ped
---@return boolean
function IsPedInHighCover(ped) end

---@param ped Ped
---@return boolean
function IsPedInMeleeCombat(ped) end

---@param ped Ped
---@param modelHash string|Hash
---@return boolean
function IsPedInModel(ped, modelHash) end

---@param ped Ped
---@return boolean
function IsPedInParachuteFreeFall(ped) end

---@param ped Ped
---@param x number
---@param y number
---@param z number
---@param range number
---@return boolean
function IsPedInSphereAreaOfAnyEnemyPeds(ped, x, y, z, range) end

---@overload fun(ped: Ped, vehicle: Vehicle): boolean
---@param ped Ped
---@param vehicle Vehicle
---@param atGetIn boolean
---@return boolean
function IsPedInVehicle(ped, vehicle, atGetIn) end

---@param ped Ped
---@return boolean
function IsPedInWrithe(ped) end

---@param ped Ped
---@return boolean
function IsPedInjured(ped) end

---@param ped Ped
---@return boolean
function IsPedJacking(ped) end

---@param ped Ped
---@return boolean
function IsPedJumping(ped) end

---@param ped Ped
---@return boolean
function IsPedJumpingOutOfVehicle(ped) end

---@param colorID number
---@return boolean
function IsPedLipstickColorValid(colorID) end

---@param colorId number
---@return boolean
function IsPedLipstickColorValid_2(colorId) end

---@param ped Ped
---@return boolean
function IsPedMale(ped) end

---@param ped Ped
---@param modelHash string|Hash
---@return boolean
function IsPedModel(ped, modelHash) end

---@param ped Ped
---@return boolean
function IsPedOnAnyBike(ped) end

---@param ped Ped
---@return boolean
function IsPedOnFoot(ped) end

---@param ped Ped
---@return boolean
function IsPedOnMount(ped) end

---@param ped Ped
---@param vehicle Vehicle
---@return boolean
function IsPedOnSpecificVehicle(ped, vehicle) end

---@param ped Ped
---@return boolean
function IsPedOnVehicle(ped) end

---@param ped Ped
---@return boolean
function IsPedOpeningADoor(ped) end

---@param ped Ped
---@return boolean
function IsPedPerformingDependentComboLimit(ped) end

---@param ped Ped
---@return boolean
function IsPedPerformingMeleeAction(ped) end

---@param ped Ped
---@return boolean
function IsPedPerformingStealthKill(ped) end

---@param ped Ped
---@return boolean
function IsPedPlantingBomb(ped) end

---@param ped Ped
---@return boolean
function IsPedPlayingBaseClipInScenario(ped) end

---@param ped Ped
---@return boolean
function IsPedProne(ped) end

---@param ped Ped
---@param componentId number
---@param drawableId number
---@param textureId number
---@return boolean
function IsPedPropValid(ped, componentId, drawableId, textureId) end

---@param ped Ped
---@return boolean
function IsPedRagdoll(ped) end

---@param ped Ped
---@return boolean
function IsPedReloading(ped) end

---@param ped Ped
---@param event number
---@return boolean
function IsPedRespondingToEvent(ped, event) end
