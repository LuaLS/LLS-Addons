---@meta

---@return boolean
function NetworkIsActivitySpectator() end

---@param networkHandle number
---@return boolean
---@return number
function NetworkIsActivitySpectatorFromHandle(networkHandle) end

---@return number
function NetworkIsAddingFriend() end

---@return boolean
function NetworkIsCableConnected() end

---@param networkHandle number
---@return boolean
---@return number
function NetworkIsChattingInPlatformParty(networkHandle) end

---@return boolean
function NetworkIsClanMembershipFinishedDownloading() end

---@return boolean
function NetworkIsClockTimeOverridden() end

---@return boolean
function NetworkIsCloudAvailable() end

---@return boolean
function NetworkIsCloudBackgroundScriptRequestPending() end

---@return boolean
function NetworkIsCloudBackgroundScriptsRequestPending() end

---@param player Player
---@return boolean
function NetworkIsConnectionEndpointRelayServer(player) end

---@param doorHash string|Hash
---@return boolean
function NetworkIsDoorNetworked(doorHash) end

---@param entity Entity
---@return boolean
function NetworkIsEntityConcealed(entity) end

---@param entity Entity
---@return boolean
function NetworkIsEntityFading(entity) end

---@return boolean
function NetworkIsFindingGamers() end

---@param networkHandle number
---@return boolean
---@return number
function NetworkIsFriend(networkHandle) end

---@param networkHandle number
---@return boolean
---@return number
function NetworkIsFriendHandleOnline(networkHandle) end

---@param friendName string
---@return boolean
function NetworkIsFriendInMultiplayer(friendName) end

---@param friendName string
---@return boolean
function NetworkIsFriendInSameTitle(friendName) end

---@param friendIndex number
---@return boolean
function NetworkIsFriendIndexOnline(friendIndex) end

---@param name string
---@return boolean
function NetworkIsFriendOnline(name) end

---@param networkHandle number
---@return boolean
---@return number
function NetworkIsFriendOnline_2(networkHandle) end

---@return boolean
function NetworkIsGameInProgress() end

---@param networkHandle number
---@return boolean
---@return number
function NetworkIsGamerBlockedByMe(networkHandle) end

---@param networkHandle number
---@return boolean
---@return number
function NetworkIsGamerInMySession(networkHandle) end

---@param networkHandle number
---@return boolean
---@return number
function NetworkIsGamerMutedByMe(networkHandle) end

---@param networkHandle number
---@return boolean
---@return number
function NetworkIsGamerTalking(networkHandle) end

---@return boolean
function NetworkIsGettingGamerStatus() end

---@param bufferSize number
---@return boolean
---@return number
function NetworkIsHandleValid(bufferSize) end

---@return boolean
function NetworkIsHost() end

---@return boolean
function NetworkIsHostOfThisScript() end

---@return boolean
function NetworkIsInMpCutscene() end

---@return boolean
function NetworkIsInParty() end

---@return boolean
function NetworkIsInPlatformParty() end

---@return boolean
function NetworkIsInPlatformPartyChat() end

---@return boolean
function NetworkIsInSession() end

---@return boolean
function NetworkIsInSpectatorMode() end

---@return boolean
function NetworkIsInTransition() end

---@return boolean
function NetworkIsInTutorialSession() end

---@param networkHandle number
---@return boolean
---@return number
function NetworkIsInactiveProfile(networkHandle) end

---@return boolean
function NetworkIsLocalPlayerInvincible() end

---@return boolean
function NetworkIsLocalTalking() end

---@return boolean
function NetworkIsMultiplayerDisabled() end

---@param netId number
---@return boolean
function NetworkIsNetworkIdAClone(netId) end

---@return boolean
function NetworkIsOfflineInvitePending() end

---@param p0 number
---@return boolean
function NetworkIsParticipantActive(p0) end

---@param networkHandle number
---@return boolean
---@return number
function NetworkIsPartyMember(networkHandle) end

---@param p0 number
---@return number
function NetworkIsPendingFriend(p0) end

---@param player Player
---@return boolean
function NetworkIsPlayerAParticipant(player) end

---@param player1 number
---@param script string
---@param player2 number
---@return boolean
function NetworkIsPlayerAParticipantOnScript(player1, script, player2) end

---@param player Player
---@return boolean
function NetworkIsPlayerActive(player) end

function NetworkIsPlayerAnimationDrawingSynchronized() end

---@param player Player
---@return boolean
function NetworkIsPlayerBlockedByMe(player) end

---@param player Player
---@return boolean
function NetworkIsPlayerConcealed(player) end

---@param player Player
---@return boolean
function NetworkIsPlayerConnected(player) end

---@param player Player
---@param index number
---@return boolean
function NetworkIsPlayerEqualToIndex(player, index) end

---@param player Player
---@return boolean
function NetworkIsPlayerFading(player) end

---@param player Player
---@return boolean
function NetworkIsPlayerInMpCutscene(player) end

---@param player Player
---@param p1 number
---@param scriptHash string|Hash
---@return boolean
function NetworkIsPlayerInScript(player, p1, scriptHash) end

---@param player Player
---@return boolean
function NetworkIsPlayerMutedByMe(player) end

---@param player Player
---@return boolean
function NetworkIsPlayerTalking(player) end

---@return boolean
function NetworkIsPsnAvailable() end

---@param scriptName string
---@param player Player
---@param p2 boolean
---@param p3 number
---@return boolean
function NetworkIsScriptActive(scriptName, player, p2, p3) end

---@param scriptHash string|Hash
---@param p1 number
---@param p2 boolean
---@param p3 number
---@return boolean
function NetworkIsScriptActiveByHash(scriptHash, p1, p2, p3) end

---@return boolean
function NetworkIsSessionActive() end

---@return boolean
function NetworkIsSessionBusy() end

---@return boolean
function NetworkIsSessionStarted() end

---@return boolean
function NetworkIsSignedIn() end

---@return boolean
function NetworkIsSignedOnline() end

---@return boolean
function NetworkIsTextChatActive() end

---@param p0 number
---@param p1 boolean
---@param p2 number
---@return boolean
function NetworkIsThisScriptMarked(p0, p1, p2) end

---@return boolean
function NetworkIsTransitionBusy() end

---@return boolean
function NetworkIsTransitionClosedCrew() end

---@return boolean
function NetworkIsTransitionClosedFriends() end

---@return boolean
function NetworkIsTransitionHost() end

---@param networkHandle number
---@return boolean
---@return number
function NetworkIsTransitionHostFromHandle(networkHandle) end

---@return boolean
function NetworkIsTransitionMatchmaking() end

---@return boolean
function NetworkIsTransitionOpenToMatchmaking() end

---@return boolean
function NetworkIsTransitionPrivate() end

---@return boolean
function NetworkIsTransitionSolo() end

---@return boolean
function NetworkIsTransitionStarted() end

---@return boolean
function NetworkIsTransitionToGame() end

---@return boolean
function NetworkIsTransitionVisibilityLocked() end

---@return boolean
function NetworkIsTunableCloudRequestPending() end

---@return boolean
function NetworkIsTutorialSessionChangePending() end

---@return number
function NetworkJoinGroupActivity() end

---@return boolean
function NetworkJoinPreviouslyFailedSession() end

---@return boolean
function NetworkJoinPreviouslyFailedTransition() end

---@param player Player
---@return boolean
function NetworkJoinTransition(player) end

---@return boolean
function NetworkLaunchTransition() end

---@return boolean
function NetworkLeaveTransition() end

---@param characterSlot number
function NetworkManualDeleteCharacter(characterSlot) end

---@param p0 number
---@return boolean
---@return number
function NetworkMarkTransitionGamerAsFullyJoined(p0) end

---@param networkHandle number
---@return string
---@return number
function NetworkMemberIdFromGamerHandle(networkHandle) end

---@param amount number
---@param p1 boolean
---@param p2 boolean
---@return boolean
function NetworkMoneyCanBet(amount, p1, p2) end

function NetworkOpenTransitionMatchmaking() end

---@param player Player
---@param toggle boolean
function NetworkOverrideChatRestrictions(player, toggle) end

---@param ms number
function NetworkOverrideClockMillisecondsPerGameMinute(ms) end

---@param hours number
---@param minutes number
---@param seconds number
function NetworkOverrideClockTime(hours, minutes, seconds) end

---@param entity Entity
---@param x number
---@param y number
---@param z number
---@param heading number
function NetworkOverrideCoordsAndHeading(entity, x, y, z, heading) end

---@param player Player
---@param toggle boolean
function NetworkOverrideReceiveRestrictions(player, toggle) end

---@param toggle boolean
function NetworkOverrideReceiveRestrictionsAll(toggle) end

---@param player Player
---@param toggle boolean
function NetworkOverrideSendRestrictions(player, toggle) end

---@param toggle boolean
function NetworkOverrideSendRestrictionsAll(toggle) end

---@param team number
---@param toggle boolean
function NetworkOverrideTeamRestrictions(team, toggle) end

---@param p0 boolean
function NetworkOverrideTransitionChat(p0) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
function NetworkPayEmployeeWage(p0, p1, p2) end

---@param amount number
---@param matchId string
---@param p2 boolean
---@param p3 boolean
function NetworkPayMatchEntryFee(amount, matchId, p2, p3) end

---@param amount number
---@param p1 boolean
---@param p2 boolean
function NetworkPayUtilityBill(amount, p1, p2) end

---@param ped Ped
function NetworkPedForceGameStateUpdate(ped) end

---@return number
function NetworkPlayerGetCheaterReason() end

---@param player Player
---@return string
function NetworkPlayerGetName(player) end

---@param player Player
---@param userID? number
---@return string
---@return number
function NetworkPlayerGetUserId(player, userID) end

---@param player Player
---@param userID? number
---@return string
---@return number
function NetworkPlayerGetUserid(player, userID) end

---@param player Player
---@return boolean
function NetworkPlayerHasHeadset(player) end

---@return number
function NetworkPlayerIdToInt() end

---@param player Player
---@return boolean
function NetworkPlayerIndexIsCheater(player) end

---@return boolean
function NetworkPlayerIsBadsport() end

---@return boolean
function NetworkPlayerIsCheater() end

---@return boolean
function NetworkPlayerIsInClan() end

---@param player Player
---@return boolean
function NetworkPlayerIsRockstarDev(player) end

---@return number
function NetworkPlayerIsUnk() end

---@param player Player
---@return boolean
function NetworkPlayerSomething(player) end

---@param p0 number
---@return number
---@return number
function NetworkQueryRespawnResults(p0) end

---@param p0 number
---@return boolean
---@return number
function NetworkQueueGamerForStatus(p0) end

function NetworkQuitMpToDesktop() end

---@param value number
---@param networkHandle? number
---@return number
function NetworkReceivePlayerJobshareCash(value, networkHandle) end

---@param index number
---@param context string
---@param reason string
---@param unk boolean
function NetworkRefundCash(index, context, reason, unk) end
