---@meta

---@param entity Entity
function NetworkRegisterEntityAsNetworked(entity) end

---@param numVars number
---@return number
function NetworkRegisterHostBroadcastVariables(numVars) end

---@param numVars number
---@return number
function NetworkRegisterPlayerBroadcastVariables(numVars) end

---@param contextHash string|Hash
---@param nameHash string|Hash
---@return boolean
---@return boolean
function NetworkRegisterTunableBoolHash(contextHash, nameHash) end

---@param contextHash string|Hash
---@param nameHash string|Hash
---@param value? number
---@return boolean
---@return number
function NetworkRegisterTunableFloatHash(contextHash, nameHash, value) end

---@param contextHash string|Hash
---@param nameHash string|Hash
---@param value? number
---@return boolean
---@return number
function NetworkRegisterTunableIntHash(contextHash, nameHash, value) end

function NetworkRemoveAllTransitionInvite() end

---@param p0 number
---@return boolean
function NetworkRemoveEntityArea(p0) end

---@param p0 number
---@return boolean
function NetworkRemovePresenceInvite(p0) end

---@param p0 number
function NetworkRemoveTransitionInvite(p0) end

function NetworkReportMyself() end

---@return boolean
function NetworkRequestCloudBackgroundScripts() end

function NetworkRequestCloudTunables() end

---@param doorID number
---@return boolean
function NetworkRequestControlOfDoor(doorID) end

---@param entity Entity
---@return boolean
function NetworkRequestControlOfEntity(entity) end

---@param netId number
---@return boolean
function NetworkRequestControlOfNetworkId(netId) end

function NetworkResetBodyTracker() end

---@param player Player
---@param x number
---@param y number
---@param z number
---@param p4 boolean
---@param p5 boolean
function NetworkRespawnCoords(player, x, y, z, p4, p5) end

---@param x number
---@param y number
---@param z number
---@param heading number
---@param nInvincibilityTime number
---@param bLeaveDeadPed boolean
function NetworkResurrectLocalPlayer(x, y, z, heading, nInvincibilityTime, bLeaveDeadPed) end

---@param earnedMoney number
function NetworkRivalDeliveryCompleted(earnedMoney) end

---@param matchmakingGroup number
function NetworkSctvSlots(matchmakingGroup) end

---@param seed number
function NetworkSeedRandomNumberGenerator(seed) end

---@param p2 number
---@param p3 number
---@return boolean
---@return number
---@return number
function NetworkSendInviteViaPresence(p2, p3) end

---@param p2 number
---@param p3 number
---@return boolean
---@return number
---@return number
function NetworkSendPresenceInvite(p2, p3) end

---@param p2 number
---@param p3 number
---@return boolean
---@return number
---@return number
function NetworkSendPresenceTransitionInvite(p2, p3) end

---@param message string
---@param networkHandle? number
---@return boolean
---@return number
function NetworkSendTextMessage(message, networkHandle) end

---@param p1 string
---@param p2 number
---@param p3 number
---@param p4 boolean
---@return boolean
---@return number
function NetworkSendTransitionGamerInstruction(p1, p2, p3, p4) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@return boolean
function NetworkSessionActivityQuickmatch(p0, p1, p2, p3) end

---@param groupId number
function NetworkSessionAddActiveMatchmakingGroup(groupId) end

---@param player Player
---@return boolean
function NetworkSessionArePlayersVotingToKick(player) end

---@param toggle boolean
function NetworkSessionBlockJoinRequests(toggle) end

function NetworkSessionCancelInvite() end

---@param p0 number
---@param p1 boolean
function NetworkSessionChangeSlots(p0, p1) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param maxPlayers number
---@param p4 boolean
---@return boolean
function NetworkSessionCrewMatchmaking(p0, p1, p2, maxPlayers, p4) end

---@param p0 boolean
---@param p1 boolean
---@return boolean
function NetworkSessionEnd(p0, p1) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param maxPlayers number
---@param p4 number
---@param p5 number
---@return number
function NetworkSessionEnter(p0, p1, p2, maxPlayers, p4, p5) end

function NetworkSessionForceCancelInvite() end

---@param p0 number
---@param p1 number
---@param maxPlayers number
---@param p3 boolean
---@return boolean
function NetworkSessionFriendMatchmaking(p0, p1, maxPlayers, p3) end

---@param networkHandle number
function NetworkSessionGetInviter(networkHandle) end

---@param player Player
---@return boolean
function NetworkSessionGetKickVote(player) end

---@param p0 number
---@return number
function NetworkSessionGetMatchmakingGroupFree(p0) end

---@return number
function NetworkSessionGetPrivateSlots() end

---@param p0 number
---@return number
function NetworkSessionGetUnk(p0) end

---@param p0 number
---@param maxPlayers number
---@param p2 boolean
---@return boolean
function NetworkSessionHost(p0, maxPlayers, p2) end

---@param p0 number
---@param maxPlayers number
---@return boolean
function NetworkSessionHostClosed(p0, maxPlayers) end

---@param p0 number
---@param maxPlayers number
---@return boolean
function NetworkSessionHostFriendsOnly(p0, maxPlayers) end

---@param p0 number
function NetworkSessionHostSinglePlayer(p0) end

---@param p0 boolean
function NetworkSessionHosted(p0) end

---@return boolean
function NetworkSessionIsClosedCrew() end

---@return boolean
function NetworkSessionIsClosedFriends() end

---@return boolean
function NetworkSessionIsInVoiceSession() end

---@param player Player
---@return boolean
function NetworkSessionIsPlayerVotedToKick(player) end

---@return boolean
function NetworkSessionIsPrivate() end

---@return boolean
function NetworkSessionIsSolo() end

---@return boolean
function NetworkSessionIsVisible() end

---@return boolean
function NetworkSessionIsVoiceSessionBusy() end

function NetworkSessionJoinInvite() end

---@param player Player
function NetworkSessionKickPlayer(player) end

function NetworkSessionLeaveSinglePlayer() end

---@param toggle boolean
function NetworkSessionMarkVisible(toggle) end

---@param matchmakingGroup number
function NetworkSessionSetMatchmakingGroup(matchmakingGroup) end

---@param playerType number
---@param playerCount number
function NetworkSessionSetMatchmakingGroupMax(playerType, playerCount) end

---@param p0 number
function NetworkSessionSetMatchmakingMentalState(p0) end

---@param p0 boolean
function NetworkSessionSetMatchmakingPropertyId(p0) end

---@param playerType number
---@param playerCount number
function NetworkSessionSetMaxPlayers(playerType, playerCount) end

---@param p0 boolean
function NetworkSessionValidateJoin(p0) end

---@param globalPtr number
function NetworkSessionVoiceConnectToPlayer(globalPtr) end

function NetworkSessionVoiceHost() end

function NetworkSessionVoiceLeave() end

---@param p0 boolean
---@param p1 number
function NetworkSessionVoiceRespondToRequest(p0, p1) end

---@param timeout number
function NetworkSessionVoiceSetTimeout(timeout) end

---@return boolean
function NetworkSessionWasInvited() end

---@param playerCount number
function NetworkSetActivityPlayerMax(playerCount) end

---@param toggle boolean
function NetworkSetActivitySpectator(toggle) end

---@param maxSpectators number
function NetworkSetActivitySpectatorMax(maxSpectators) end

---@param toggle boolean
---@param player Player
function NetworkSetChoiceMigrateOptions(toggle, player) end

---@param p0 number
---@return boolean
---@return number
function NetworkSetCurrentDataManagerHandle(p0) end

---@param missionId string
function NetworkSetCurrentMissionId(missionId) end

---@param mpSettingSpawn string|Hash
function NetworkSetCurrentSpawnSetting(mpSettingSpawn) end

---@param p0 number
---@return boolean
---@return number
function NetworkSetCurrentlySelectedGamerHandleFromInviteMenu(p0) end

---@param entity Entity
---@param toggle boolean
function NetworkSetEntityCanBlend(entity, toggle) end

---@param entity Entity
---@param p1 boolean
function NetworkSetEntityGhostedWithOwner(entity, p1) end

---@param entity Entity
---@param toggle boolean
function NetworkSetEntityInvisibleToNetwork(entity, toggle) end

---@param entity Entity
---@param toggle boolean
function NetworkSetEntityVisibleToNetwork(entity, toggle) end

---@param toggle boolean
function NetworkSetFriendlyFireOption(toggle) end

---@param networkHandle number
function NetworkSetGamerInvitedToTransition(networkHandle) end

---@param toggle boolean
function NetworkSetInFreeCamMode(toggle) end

---@param p0 boolean
---@param p1 boolean
function NetworkSetInMpCutscene(p0, p1) end

---@param toggle boolean
---@param playerPed number
function NetworkSetInSpectatorMode(toggle, playerPed) end

---@param toggle boolean
---@param playerPed number
---@param p2 boolean
function NetworkSetInSpectatorModeExtended(toggle, playerPed, p2) end

---@param networkHandle number
function NetworkSetInviteOnCallForInviteMenu(networkHandle) end

---@param p0 boolean
---@param p1 number
function NetworkSetKeepFocuspoint(p0, p1) end

---@param time number
function NetworkSetLocalPlayerInvincibleTime(time) end

---@param toggle boolean
function NetworkSetLocalPlayerSyncLookAt(toggle) end

function NetworkSetMissionFinished() end

---@param netID number
---@param toggle boolean
function NetworkSetNetworkIdDynamic(netID, toggle) end

---@param toggle boolean
function NetworkSetNoSpectatorChat(toggle) end

---@param object Object
---@param enabled boolean
function NetworkSetObjectForceStaticBlend(object, enabled) end

---@param toggle boolean
function NetworkSetOverrideSpectatorMode(toggle) end

---@param toggle boolean
function NetworkSetPlayerIsPassive(toggle) end

---@param id number
function NetworkSetPropertyId(id) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSetRichPresence(p0, p1, p2, p3) end

---@param p0 number
---@param textLabel string
function NetworkSetRichPresenceString(p0, textLabel) end

---@param p0 number
---@param textLabel string
function NetworkSetRichPresence_2(p0, textLabel) end

function NetworkSetScriptIsSafeForNetworkGame() end

---@param toggle boolean
function NetworkSetScriptReadyForEvents(toggle) end

---@param value number
function NetworkSetTalkerProximity(value) end

---@param toggle boolean
function NetworkSetTeamOnlyChat(toggle) end

---@param maxNumMissionParticipants number
---@param p1 boolean
---@param instanceId number
function NetworkSetThisScriptIsNetworkScript(maxNumMissionParticipants, p1, instanceId) end

---@param p0 number
---@param p1 boolean
---@param p2 number
---@return boolean
function NetworkSetThisScriptMarked(p0, p1, p2) end

---@param p0 number
function NetworkSetTransitionActivityId(p0) end

---@param p0 number
function NetworkSetTransitionCreatorHandle(p0) end

---@param p0 boolean
---@param p1 boolean
function NetworkSetTransitionVisibilityLock(p0, p1) end

---@param toggle boolean
function NetworkSetVehicleTestDrive(toggle) end

---@param vehicle Vehicle
---@param toggle boolean
function NetworkSetVehicleWheelsDestructible(vehicle, toggle) end

---@param toggle boolean
function NetworkSetVoiceActive(toggle) end

---@param channel number
function NetworkSetVoiceChannel(channel) end

---@param quantity number
---@return boolean
---@return number
function NetworkShopBasketAddItem(quantity) end

---@param p0 number
---@param p1? number
---@return boolean
---@return number
function NetworkShopBasketApplyServerData(p0, p1) end

---@return boolean
function NetworkShopBasketEnd() end

---@return boolean
function NetworkShopBasketIsFull() end

---@param categoryHash string|Hash
---@param actionHash string|Hash
---@param flags number
---@return boolean
---@return number
function NetworkShopBasketStart(categoryHash, actionHash, flags) end

---@param categoryHash string|Hash
---@param itemHash string|Hash
---@param actionTypeHash string|Hash
---@param value number
---@param flags number
---@return boolean
---@return number
function NetworkShopBeginService(categoryHash, itemHash, actionTypeHash, value, flags) end

---@return boolean
function NetworkShopCashTransferSetTelemetryNonceSeed() end

---@param transactionId number
---@return boolean
function NetworkShopCheckoutStart(transactionId) end

---@return boolean
function NetworkShopDeleteSetTelemetryNonceSeed() end

---@param name string
---@return boolean
function NetworkShopDoesItemExist(name) end

---@param hash string|Hash
---@return boolean
function NetworkShopDoesItemExistHash(hash) end
