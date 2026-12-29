---@meta

---@return boolean
function NetworkAreRosAvailable() end

---@return boolean
function NetworkAreSocialClubPoliciesCurrent() end

---@param p0 number
---@return boolean
function NetworkAreTransitionDetailsValid(p0) end

---@param netScene number
---@param entity Entity
---@param bone number
function NetworkAttachSynchronisedSceneToEntity(netScene, entity, bone) end

function NetworkBail() end

function NetworkBailTransition() end

function NetworkBailTransitionQuickmatch() end

---@param toggle boolean
function NetworkBlockInvites(toggle) end

---@param toggle boolean
function NetworkBlockInvites_2(toggle) end

---@param toggle boolean
function NetworkBlockJoinQueueInvites(toggle) end

---@param p0 boolean
function NetworkBlockKickedPlayers(p0) end

---@param cost number
---@param p1 boolean
---@param p2 boolean
function NetworkBuyAirstrike(cost, p1, p2) end

---@param p0 number
---@param p1 number
---@param p2 boolean
---@param p3 boolean
function NetworkBuyBackupGang(p0, p1, p2, p3) end

---@param amount number
---@param victim number
---@param p2 boolean
---@param p3 boolean
function NetworkBuyBounty(amount, victim, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 string|Hash
---@param p3 boolean
---@param p4 boolean
function NetworkBuyContraband(p0, p1, p2, p3, p4) end

---@param amountSpent number
---@param p1 number
---@param p2 boolean
---@param p3 boolean
function NetworkBuyFairgroundRide(amountSpent, p1, p2, p3) end

---@param cost number
---@param p1 boolean
---@param p2 boolean
function NetworkBuyHealthcare(cost, p1, p2) end

---@param cost number
---@param p1 boolean
---@param p2 boolean
function NetworkBuyHeliStrike(cost, p1, p2) end

---@param amount number
---@param item string|Hash
---@param p2 number
---@param p3 number
---@param p4 boolean
---@param item_name string
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 boolean
function NetworkBuyItem(amount, item, p2, p3, p4, item_name, p6, p7, p8, p9) end

---@param p0 number
---@param p1 number
---@param p2 boolean
---@param p3 boolean
function NetworkBuyLotteryTicket(p0, p1, p2, p3) end

---@param propertyCost number
---@param propertyName string|Hash
---@param p2 boolean
---@param p3 boolean
function NetworkBuyProperty(propertyCost, propertyName, p2, p3) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
function NetworkBuySmokes(p0, p1, p2) end

function NetworkCacheLocalPlayerHeadBlendData() end

---@param loadingState number
---@return boolean
---@return number
function NetworkCanAccessMultiplayer(loadingState) end

---@return boolean
function NetworkCanBail() end

---@param amount number
---@return boolean
function NetworkCanBet(amount) end

---@param cost number
---@return boolean
function NetworkCanBuyLotteryTicket(cost) end

---@param networkHandle number
---@return boolean
---@return number
function NetworkCanCommunicateWithGamer(networkHandle) end

---@param networkHandle number
---@return boolean
---@return number
function NetworkCanCommunicateWithGamer_2(networkHandle) end

---@return boolean
function NetworkCanEnterMultiplayer() end

---@param networkHandle number
---@return boolean
---@return number
function NetworkCanGamerPlayMultiplayerWithMe(networkHandle) end

---@param netId number
---@return boolean
function NetworkCanNetworkIdBeSeen(netId) end

---@param networkHandle number
---@return boolean
---@return number
function NetworkCanPlayMultiplayerWithGamer(networkHandle) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@return boolean
function NetworkCanReceivePlayerCash(p0, p1, p2, p3) end

---@return boolean
function NetworkCanSessionEnd() end

---@return boolean
function NetworkCanSetWaypoint() end

---@return boolean
function NetworkCanShareJobCash() end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
---@param p4 number
---@return boolean
function NetworkCanSpendMoney(p0, p1, p2, p3, p4) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
---@param p5 number
---@return boolean
---@return number
function NetworkCanSpendMoney_2(p0, p1, p2, p3, p5) end

---@param networkHandle number
---@return boolean
---@return number
function NetworkCanViewGamerUserContent(networkHandle) end

function NetworkCancelRespawnSearch() end

---@param p0 number
---@return boolean
function NetworkCasinoCanGamble(p0) end

---@return boolean
function NetworkCasinoCanPurchaseChipsWithPvc() end

---@return boolean
function NetworkCasinoCanPurchaseChipsWithPvc_2() end

---@param hash string|Hash
---@return boolean
function NetworkCasinoCanUseGamblingType(hash) end

---@param p0 number
---@param p1 number
---@return boolean
function NetworkCasinoPurchaseChips(p0, p1) end

---@param p0 number
---@param p1 number
---@return boolean
function NetworkCasinoSellChips(p0, p1) end

---@param p0 number
---@param p1 number
function NetworkChangeTransitionSlots(p0, p1) end

---@param toggle boolean
function NetworkChatMute(toggle) end

---@param p0 number
---@param p1 number
---@param p2 boolean
---@return boolean
function NetworkCheckCommunicationPrivileges(p0, p1, p2) end

---@param p0 number
---@return boolean
---@return number
function NetworkCheckDataManagerForHandle(p0) end

---@param friendDataIndex number
---@param networkHandle? number
---@return boolean
---@return number
function NetworkCheckDataManagerSucceededForHandle(friendDataIndex, networkHandle) end

---@param p0 number
---@param p1 number
---@param p2 boolean
---@return boolean
function NetworkCheckUserContentPrivileges(p0, p1, p2) end

---@param animDict string
---@param animName string
---@return boolean
function NetworkClanAnimation(animDict, animName) end

---@return boolean
function NetworkClanAnyDownloadMembershipPending() end

---@param networkHandle number
---@return boolean
---@return number
function NetworkClanDownloadMembership(networkHandle) end

---@param p0 number
---@return boolean
---@return number
function NetworkClanDownloadMembershipPending(p0) end

---@param txdName string
---@return boolean
---@return number
function NetworkClanGetEmblemTxdName(txdName) end

---@return number
function NetworkClanGetLocalMembershipsCount() end

---@param membershipIndex number
---@return boolean
---@return number
---@return number
function NetworkClanGetMembership(membershipIndex) end

---@param p0 number
---@return number
---@return number
function NetworkClanGetMembershipCount(p0) end

---@param p1 number
---@return boolean
---@return number
function NetworkClanGetMembershipDesc(p1) end

---@param membershipIndex number
---@return boolean
---@return number
function NetworkClanGetMembershipValid(membershipIndex) end

---@return number
function NetworkClanGetNumMembershipDesc() end

---@param bufferSize number
---@param formattedTag string
---@return number
function NetworkClanGetUiFormattedTag(bufferSize, formattedTag) end

---@param p0 number
---@param p1? number
---@return boolean
---@return number
function NetworkClanIsEmblemReady(p0, p1) end

---@param bufferSize number
---@return boolean
---@return number
function NetworkClanIsRockstarClan(bufferSize) end

---@param clanDesc number
---@return boolean
function NetworkClanJoin(clanDesc) end

---@param bufferSize number
---@return boolean
---@return number
---@return number
function NetworkClanPlayerGetDesc(bufferSize) end

---@param networkHandle number
---@return boolean
---@return number
function NetworkClanPlayerIsActive(networkHandle) end

---@param p0 number
function NetworkClanReleaseEmblem(p0) end

---@param p0 number
---@return boolean
---@return number
function NetworkClanRemoteMembershipsAreInCache(p0) end

---@param p0 number
---@return boolean
function NetworkClanRequestEmblem(p0) end

---@return boolean
function NetworkClanServiceIsValid() end

---@param characterSlot number
function NetworkClearCharacterWallet(characterSlot) end

function NetworkClearClockTimeOverride() end

---@return number
function NetworkClearFollowInvite() end

function NetworkClearFollowers() end

function NetworkClearFoundGamers() end

function NetworkClearGetGamerStatus() end

function NetworkClearGroupActivity() end

function NetworkClearPropertyId() end

function NetworkClearTransitionCreatorHandle() end

function NetworkClearVoiceChannel() end

function NetworkClearVoiceProximityOverride() end

function NetworkCloseTransitionMatchmaking() end

---@param entity Entity
---@param toggle boolean
function NetworkConcealEntity(entity, toggle) end

---@param player Player
---@param toggle boolean
---@param bAllowDamagingWhileConcealed boolean
function NetworkConcealPlayer(player, toggle, bAllowDamagingWhileConcealed) end

---@param netSceneId number
---@return number
function NetworkConvertSynchronisedSceneToSynchronizedScene(netSceneId) end

---@param ped Ped
---@param player Player
---@return boolean
function NetworkCopyPedBlendData(ped, player) end

---@param x number
---@param y number
---@param z number
---@param xRot number
---@param yRot number
---@param zRot number
---@param rotationOrder number
---@param holdLastFrame boolean
---@param looped boolean
---@param phaseToStopScene number
---@param phaseToStartScene number
---@param animSpeed number
---@return number
function NetworkCreateSynchronisedScene(x, y, z, xRot, yRot, zRot, rotationOrder, holdLastFrame, looped, phaseToStopScene, phaseToStartScene, animSpeed) end

---@param amount number
---@param p1 string
---@param p2 string
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
function NetworkDeductCash(amount, p1, p2, p3, p4, p5) end

---@param characterSlot number
---@param p1 boolean
---@param p2 boolean
function NetworkDeleteCharacter(characterSlot, p1, p2) end

---@return boolean
function NetworkDidFindGamersSucceed() end

---@return boolean
function NetworkDidGetGamerStatusSucceed() end

---@param player Player
---@param toggle boolean
function NetworkDisableInvincibleFlashing(player, toggle) end

---@param toggle boolean
function NetworkDisableLeaveRemotePedBehind(toggle) end

---@param netID number
function NetworkDisableProximityMigration(netID) end

---@param p1 number
---@return number
---@return number
function NetworkDisplaynamesFromHandlesStart(p1) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@return boolean
function NetworkDoTransitionQuickmatch(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@return boolean
function NetworkDoTransitionQuickmatchAsync(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p5 number
---@return boolean
---@return number
function NetworkDoTransitionQuickmatchWithGroup(p0, p1, p2, p3, p5) end

---@param p1 number
---@param p2 boolean
---@param players number
---@param p4 boolean
---@return boolean
---@return number
function NetworkDoTransitionToFreemode(p1, p2, players, p4) end

---@param p0 boolean
---@param maxPlayers number
---@return boolean
function NetworkDoTransitionToGame(p0, maxPlayers) end

---@param players number
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
---@return boolean
---@return number
---@return number
function NetworkDoTransitionToNewFreemode(players, p3, p4, p5) end

---@param p0 boolean
---@param maxPlayers number
---@param p2 boolean
---@return boolean
function NetworkDoTransitionToNewGame(p0, maxPlayers, p2) end

---@param netId number
---@return boolean
function NetworkDoesEntityExistWithNetworkId(netId) end

---@param netId number
---@return boolean
function NetworkDoesNetworkIdExist(netId) end

---@param tunableContext string
---@param tunableName string
---@return boolean
function NetworkDoesTunableExist(tunableContext, tunableName) end

---@param tunableContext string|Hash
---@param tunableName string|Hash
---@return boolean
function NetworkDoesTunableExistHash(tunableContext, tunableName) end

---@param p0 number
---@param p1 number
---@param p2 number
function NetworkEarnBoss(p0, p1, p2) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkEarnBossAgency(p0, p1, p2, p3) end

---@param p0 number
function NetworkEarnBountyHunterReward(p0) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
function NetworkEarnCasinoHeist(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
function NetworkEarnCasinoHeistBonus(p0, p1, p2, p3, p4) end

---@param amount number
---@param p1 number
function NetworkEarnCollectableCompletedCollection(amount, p1) end

---@param p0 number
function NetworkEarnFmbbWageBonus(p0) end

---@param p0 number
---@param p1 number
function NetworkEarnFromAiTargetKill(p0, p1) end

---@param p0 number
---@param p1 string
---@param p2? number
---@return number
function NetworkEarnFromAmbientJob(p0, p1, p2) end

---@param amount number
---@param p1 number
function NetworkEarnFromArenaCareerProgression(amount, p1) end

---@param amount number
---@param p1 number
function NetworkEarnFromArenaSkillLevelProgression(amount, p1) end

---@param amount number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkEarnFromArenaWar(amount, p1, p2, p3) end

---@param amount number
function NetworkEarnFromArmourTruck(amount) end

---@param amount number
function NetworkEarnFromAssassinateTargetKilled(amount) end

---@param amount number
function NetworkEarnFromAssassinateTargetKilled_2(amount) end

---@param p0 number
---@param p1 number
function NetworkEarnFromAutoshopBusiness(p0, p1) end

---@param p0 number
function NetworkEarnFromAutoshopIncome(p0) end

---@param amount number
function NetworkEarnFromBbEventBonus(amount) end
