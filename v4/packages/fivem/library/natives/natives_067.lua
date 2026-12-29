---@meta

---@param ped Ped
---@param x number
---@param y number
---@param z number
function SetParachuteTaskTarget(ped, x, y, z) end

---@param ped Ped
---@param thrust number
function SetParachuteTaskThrust(ped, thrust) end

---@param multiplier number
function SetParkedVehicleDensityMultiplierThisFrame(multiplier) end

---@param oldAsset string
---@param newAsset string
function SetParticleFxAssetOldToNew(oldAsset, newAsset) end

---@param toggle boolean
function SetParticleFxBloodScale(toggle) end

---@param scale number
function SetParticleFxBulletImpactScale(scale) end

---@param vehicle Vehicle
---@param p1 boolean
function SetParticleFxCamInsideNonplayerVehicle(vehicle, p1) end

---@param p0 boolean
function SetParticleFxCamInsideVehicle(p0) end

---@param ptfxHandle number
---@param alpha number
function SetParticleFxLoopedAlpha(ptfxHandle, alpha) end

---@param ptfxHandle number
---@param r number
---@param g number
---@param b number
---@param bLocalOnly boolean
function SetParticleFxLoopedColour(ptfxHandle, r, g, b, bLocalOnly) end

---@param ptfxHandle number
---@param propertyName string
---@param amount number
---@param noNetwork boolean
function SetParticleFxLoopedEvolution(ptfxHandle, propertyName, amount, noNetwork) end

---@param ptfxHandle number
---@param range number
function SetParticleFxLoopedFarClipDist(ptfxHandle, range) end

---@param ptfxHandle number
---@param x number
---@param y number
---@param z number
---@param rotX number
---@param rotY number
---@param rotZ number
function SetParticleFxLoopedOffsets(ptfxHandle, x, y, z, rotX, rotY, rotZ) end

---@param ptfxHandle number
---@param range number
function SetParticleFxLoopedRange(ptfxHandle, range) end

---@param ptfxHandle number
---@param scale number
function SetParticleFxLoopedScale(ptfxHandle, scale) end

---@param alpha number
function SetParticleFxNonLoopedAlpha(alpha) end

---@param r number
---@param g number
---@param b number
function SetParticleFxNonLoopedColour(r, g, b) end

---@param p0 number
---@param p1 number
---@param scale number
function SetParticleFxNonLoopedEmitterScale(p0, p1, scale) end

---@param oldAsset string
---@param newAsset string
function SetParticleFxOverride(oldAsset, newAsset) end

---@param p0 number
function SetParticleFxShootoutBoat(p0) end

---@param toggle boolean
function SetPauseMenuActive(toggle) end

---@param state boolean
function SetPauseMenuPedLighting(state) end

---@param state boolean
function SetPauseMenuPedSleepState(state) end

---@param ped Ped
---@param accuracy number
function SetPedAccuracy(ped, accuracy) end

---@param ped Ped
---@param hasCone boolean
function SetPedAiBlip(ped, hasCone) end

---@param ped Ped
---@param toggle boolean
function SetPedAiBlipForcedOn(ped, toggle) end

---@param ped Ped
---@param gangId number
function SetPedAiBlipGangId(ped, gangId) end

---@param ped Ped
---@param toggle boolean
function SetPedAiBlipHasCone(ped, toggle) end

---@param ped Ped
---@param range number
function SetPedAiBlipNoticeRange(ped, range) end

---@param ped Ped
---@param spriteId number
function SetPedAiBlipSprite(ped, spriteId) end

---@param ped Ped
---@param value number
function SetPedAlertness(ped, value) end

---@param ped Ped
---@param toggle boolean
function SetPedAllowVehiclesOverride(ped, toggle) end

---@param ped Ped
---@param toggle boolean
function SetPedAllowedToDuck(ped, toggle) end

---@param ped Ped
---@param stance number
---@param animDictionary string
---@param animationName string
---@param p4 number
---@param p5 boolean
function SetPedAlternateMovementAnim(ped, stance, animDictionary, animationName, p4, p5) end

---@param ped Ped
---@param animDict string
---@param animName string
---@param p3 number
---@param p4 boolean
function SetPedAlternateWalkAnim(ped, animDict, animName, p3, p4) end

---@param ped Ped
---@param weaponHash string|Hash
---@param ammo number
function SetPedAmmo(ped, weaponHash, ammo) end

---@param ped Ped
---@param ammoType string|Hash
---@param ammo number
function SetPedAmmoByType(ped, ammoType, ammo) end

---@param ped Ped
---@param ammo number
function SetPedAmmoToDrop(ped, ammo) end

---@param ped Ped
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 boolean
---@param p9 boolean
function SetPedAngledDefensiveArea(ped, p1, p2, p3, p4, p5, p6, p7, p8, p9) end

---@param ped Ped
---@param toggle boolean
function SetPedAoBlobRendering(ped, toggle) end

---@param ped Ped
---@param amount number
function SetPedArmour(ped, amount) end

---@param ped Ped
---@param toggle boolean
function SetPedAsCop(ped, toggle) end

---@param ped Ped
---@param toggle boolean
function SetPedAsEnemy(ped, toggle) end

---@param ped Ped
---@param groupId number
function SetPedAsGroupLeader(ped, groupId) end

---@param ped Ped
---@param groupId number
function SetPedAsGroupMember(ped, groupId) end

---@param ped Ped
function SetPedAsNoLongerNeeded(ped) end

---@param ped Ped
---@param toggle boolean
function SetPedAudioFootstepLoud(ped, toggle) end

---@param ped Ped
---@param enabled boolean
function SetPedAudioFootstepQuiet(ped, enabled) end

---@param ped Ped
---@param p1 boolean
function SetPedAudioGender(ped, p1) end

---@param ped Ped
---@param father number
---@param mother number
---@param fathersSide number
---@param mothersSide number
function SetPedBlendFromParents(ped, father, mother, fathersSide, mothersSide) end

---@param ped Ped
---@param toggle boolean
function SetPedBlocksPathingWhenDead(ped, toggle) end

---@param ped Ped
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
function SetPedBoundsOrientation(ped, p1, p2, p3, p4, p5) end

---@param ped Ped
---@param toggle boolean
function SetPedCanArmIk(ped, toggle) end

---@param ped Ped
---@param toggle boolean
function SetPedCanBeDraggedOut(ped, toggle) end

---@param ped Ped
---@param state number
function SetPedCanBeKnockedOffVehicle(ped, state) end

---@param ped Ped
---@param toggle boolean
function SetPedCanBeShotInVehicle(ped, toggle) end

---@param ped Ped
---@param toggle boolean
function SetPedCanBeTargetedWhenInjured(ped, toggle) end

---@param ped Ped
---@param toggle boolean
function SetPedCanBeTargetedWithoutLos(ped, toggle) end

---@param ped Ped
---@param toggle boolean
function SetPedCanBeTargetted(ped, toggle) end

---@param ped Ped
---@param player Player
---@param toggle boolean
function SetPedCanBeTargettedByPlayer(ped, player, toggle) end

---@param ped Ped
---@param team number
---@param toggle boolean
function SetPedCanBeTargettedByTeam(ped, team, toggle) end

---@param ped Ped
---@param toggle boolean
function SetPedCanCowerInCover(ped, toggle) end

---@param ped Ped
---@param toggle boolean
function SetPedCanEvasiveDive(ped, toggle) end

---@param ped Ped
---@param toggle boolean
function SetPedCanHeadIk(ped, toggle) end

---@param ped Ped
---@param toggle boolean
function SetPedCanLegIk(ped, toggle) end

---@param ped Ped
---@param loseProps boolean
---@param p2 number
function SetPedCanLosePropsOnDamage(ped, loseProps, p2) end

---@param ped Ped
---@param toggle boolean
function SetPedCanPeekInCover(ped, toggle) end

---@param ped Ped
---@param toggle boolean
function SetPedCanPlayAmbientAnims(ped, toggle) end

---@param ped Ped
---@param toggle boolean
function SetPedCanPlayAmbientBaseAnims(ped, toggle) end

---@param ped Ped
---@param bBlockIdleClips boolean
---@param bRemoveIdleClipIfPlaying boolean
function SetPedCanPlayAmbientIdles(ped, bBlockIdleClips, bRemoveIdleClipIfPlaying) end

---@param ped Ped
---@param toggle boolean
function SetPedCanPlayGestureAnims(ped, toggle) end

---@param ped Ped
---@param p1 boolean
function SetPedCanPlayInjuredAnims(ped, p1) end

---@param ped Ped
---@param toggle boolean
---@param p2 boolean
function SetPedCanPlayVisemeAnims(ped, toggle, p2) end

---@param ped Ped
---@param toggle boolean
function SetPedCanRagdoll(ped, toggle) end

---@param ped Ped
---@param toggle boolean
function SetPedCanRagdollFromPlayerImpact(ped, toggle) end

---@param ped Ped
---@param p1 boolean
---@param p2 boolean
function SetPedCanSmashGlass(ped, p1, p2) end

---@param ped Ped
---@param toggle boolean
function SetPedCanSwitchWeapon(ped, toggle) end

---@param pedHandle number
---@param groupHandle number
---@param toggle boolean
function SetPedCanTeleportToGroupLeader(pedHandle, groupHandle, toggle) end

---@param ped Ped
---@param toggle boolean
function SetPedCanTorsoIk(ped, toggle) end

---@param ped Ped
---@param p1 boolean
function SetPedCanTorsoReactIk(ped, p1) end

---@param ped Ped
---@param p1 boolean
function SetPedCanTorsoVehicleIk(ped, p1) end

---@param ped Ped
---@param toggle boolean
function SetPedCanUseAutoConversationLookat(ped, toggle) end

---@param ped Ped
---@param value number
function SetPedCapsule(ped, value) end

---@param ped Ped
---@param xBias number
---@param yBias number
function SetPedChanceOfFiringBlanks(ped, xBias, yBias) end

---@param ped Ped
---@param enabled boolean
function SetPedClothEventsEnabled(ped, enabled) end

---@param ped Ped
---@param p1 number
function SetPedClothPackageIndex(ped, p1) end

---@param p0 number
---@param p1 number
function SetPedClothProne(p0, p1) end

---@param ped Ped
---@param componentId number
---@param collection string
---@param drawableId number
---@param textureId number
---@param paletteId number
function SetPedCollectionComponentVariation(ped, componentId, collection, drawableId, textureId, paletteId) end

---@param ped Ped
---@param anchorPoint number
---@param collection string
---@param propIndex number
---@param textureId number
function SetPedCollectionPreloadPropData(ped, anchorPoint, collection, propIndex, textureId) end

---@param ped Ped
---@param componentId number
---@param collection string
---@param drawableId number
---@param textureId number
function SetPedCollectionPreloadVariationData(ped, componentId, collection, drawableId, textureId) end

---@param ped Ped
---@param anchorPoint number
---@param collection string
---@param propIndex number
---@param textureId number
---@param attach boolean
function SetPedCollectionPropIndex(ped, anchorPoint, collection, propIndex, textureId, attach) end

---@param ped Ped
---@param p1 number
function SetPedCombatAbility(ped, p1) end

---@param ped Ped
---@param attributeIndex number
---@param enabled boolean
function SetPedCombatAttributes(ped, attributeIndex, enabled) end

---@param ped Ped
---@param combatMovement number
function SetPedCombatMovement(ped, combatMovement) end

---@param ped Ped
---@param range number
function SetPedCombatRange(ped, range) end

---@param ped Ped
---@param componentId number
---@param drawableId number
---@param textureId number
---@param paletteId number
function SetPedComponentVariation(ped, componentId, drawableId, textureId, paletteId) end

---@param ped Ped
---@param flagId number
---@param value boolean
function SetPedConfigFlag(ped, flagId, value) end

---@param ped Ped
---@param posX number
---@param posY number
---@param posZ number
function SetPedCoordsKeepVehicle(ped, posX, posY, posZ) end

---@param ped Ped
---@param posX number
---@param posY number
---@param posZ number
function SetPedCoordsNoGang(ped, posX, posY, posZ) end

---@param ped Ped
---@param p1 string
function SetPedCoverClipsetOverride(ped, p1) end

---@param ped Ped
---@param p1 string
function SetPedCowerHash(ped, p1) end

---@param ped Ped
---@param visible boolean
---@param deselectWeapon boolean
---@param p3 boolean
---@param p4 boolean
function SetPedCurrentWeaponVisible(ped, visible, deselectWeapon, p3, p4) end

---@param ped Ped
function SetPedCycleVehicleWeaponsOnly(ped) end

---@param ped Ped
---@param collection string|Hash
---@param overlay string|Hash
function SetPedDecoration(ped, collection, overlay) end

---@param ped Ped
function SetPedDefaultComponentVariation(ped) end

---@param ped Ped
---@param attachPed number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 boolean
---@param p10 boolean
function SetPedDefensiveAreaAttachedToPed(ped, attachPed, p2, p3, p4, p5, p6, p7, p8, p9, p10) end

---@param ped Ped
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 boolean
function SetPedDefensiveAreaDirection(ped, p1, p2, p3, p4) end

---@param ped Ped
---@param target number
---@param xOffset number
---@param yOffset number
---@param zOffset number
---@param radius number
---@param p6 boolean
function SetPedDefensiveSphereAttachedToPed(ped, target, xOffset, yOffset, zOffset, radius, p6) end

---@param ped Ped
---@param target number
---@param xOffset number
---@param yOffset number
---@param zOffset number
---@param radius number
---@param p6 boolean
function SetPedDefensiveSphereAttachedToVehicle(ped, target, xOffset, yOffset, zOffset, radius, p6) end

---@param multiplier number
function SetPedDensityMultiplierThisFrame(multiplier) end

---@param ped Ped
---@param heading number
function SetPedDesiredHeading(ped, heading) end

---@param ped Ped
---@param p1 number
function SetPedDesiredMoveBlendRatio(ped, p1) end

---@param ped Ped
---@param toggle boolean
function SetPedDiesInSinkingVehicle(ped, toggle) end

---@param ped Ped
---@param toggle boolean
function SetPedDiesInVehicle(ped, toggle) end

---@param ped Ped
---@param toggle boolean
function SetPedDiesInWater(ped, toggle) end

---@param ped Ped
---@param toggle boolean
function SetPedDiesInstantlyInWater(ped, toggle) end

---@param ped Ped
---@param toggle boolean
function SetPedDiesWhenInjured(ped, toggle) end

---@param ped Ped
---@param clipset string
function SetPedDriveByClipsetOverride(ped, clipset) end

---@param ped Ped
---@param weaponHash string|Hash
---@param xOffset number
---@param yOffset number
---@param zOffset number
---@param ammoCount number
function SetPedDropsInventoryWeapon(ped, weaponHash, xOffset, yOffset, zOffset, ammoCount) end

---@param ped Ped
function SetPedDropsWeapon(ped) end

---@param ped Ped
---@param toggle boolean
function SetPedDropsWeaponsWhenDead(ped, toggle) end

---@param ped Ped
---@param toggle boolean
function SetPedDucking(ped, toggle) end

---@param ped Ped
---@param intensity number
function SetPedEmissiveIntensity(ped, intensity) end

---@param ped Ped
---@param toggle boolean
function SetPedEnableWeaponBlocking(ped, toggle) end

---@param vehicle Vehicle
---@param entity Entity
---@return boolean
function SetPedEnabledBikeRingtone(vehicle, entity) end

---@param ped Ped
---@param hasCone boolean
function SetPedEnemyAiBlip(ped, hasCone) end

---@param ped Ped
---@param r number
---@param g number
---@param b number
function SetPedEnveffColorModulator(ped, r, g, b) end

---@param ped Ped
---@param value number
function SetPedEnveffScale(ped, value) end
