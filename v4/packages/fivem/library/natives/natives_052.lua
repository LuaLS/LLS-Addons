---@meta

---@param entity Entity
---@return vector3
function NetworkGetLastVelocityReceived(entity) end

---@param bufferSize number
---@return number
function NetworkGetLocalHandle(bufferSize) end

---@param netSceneId number
---@return number
function NetworkGetLocalSceneFromNetworkId(netSceneId) end

---@return number
function NetworkGetMaxFriends() end

---@return number
function NetworkGetMaxNumParticipants() end

---@param entity Entity
---@return number
function NetworkGetNetworkIdFromEntity(entity) end

---@return number
function NetworkGetNumBodyTrackers() end

---@return number
function NetworkGetNumConnectedPlayers() end

---@return number
function NetworkGetNumFoundGamers() end

---@return number
function NetworkGetNumParticipants() end

---@return number
function NetworkGetNumParticipantsHost() end

---@return number
function NetworkGetNumPresenceInvites() end

---@param p1 number
---@param p2 number
---@return number
---@return number
function NetworkGetNumScriptParticipants(p1, p2) end

---@param player Player
---@return number
function NetworkGetNumUnackedForPlayer(player) end

---@param player Player
---@return number
function NetworkGetOldestResendCountForPlayer(player) end

---@param index number
---@return number
function NetworkGetParticipantIndex(index) end

---@param dataSize number
---@return number
---@return number
function NetworkGetPlatformPartyMembers(dataSize) end

---@return number
function NetworkGetPlatformPartyUnk() end

---@param player Player
---@return vector3
function NetworkGetPlayerCoords(player) end

---@param txdName string
---@return boolean
---@return number
function NetworkGetPlayerCrewEmblemTxdName(txdName) end

---@param networkHandle number
---@return number
---@return number
function NetworkGetPlayerFromGamerHandle(networkHandle) end

---@param player Player
---@return number
function NetworkGetPlayerIndex(player) end

---@param ped Ped
---@return Player
function NetworkGetPlayerIndexFromPed(ped) end

---@param player Player
---@return number
function NetworkGetPlayerLoudness(player) end

---@param player Player
---@return boolean
function NetworkGetPlayerOwnsWaypoint(player) end

---@param player Player
---@return number
function NetworkGetPlayerTutorialSessionInstance(player) end

---@return number
function NetworkGetPositionHashOfThisScript() end

---@param p0 number
---@return string
function NetworkGetPresenceInviteContentId(p0) end

---@param p0 number
---@return boolean
function NetworkGetPresenceInviteFromAdmin(p0) end

---@param p0 number
---@param p1? number
---@return boolean
---@return number
function NetworkGetPresenceInviteHandle(p0, p1) end

---@param p0 number
---@return number
function NetworkGetPresenceInviteId(p0) end

---@param inviteIndex number
---@return string
function NetworkGetPresenceInviteInviter(inviteIndex) end

---@param p0 number
---@return boolean
function NetworkGetPresenceInviteIsTournament(p0) end

---@param p0 number
---@return number
function NetworkGetPresenceInvitePlaylistCurrent(p0) end

---@param p0 number
---@return number
function NetworkGetPresenceInvitePlaylistLength(p0) end

---@param inviteIndex number
---@return number
function NetworkGetPresenceInviteSessionId(inviteIndex) end

function NetworkGetPrimaryClanDataCancel() end

---@return number
function NetworkGetPrimaryClanDataClear() end

---@return boolean
---@return number
---@return number
function NetworkGetPrimaryClanDataNew() end

---@return number
function NetworkGetPrimaryClanDataPending() end

---@param p1 number
---@return boolean
---@return number
function NetworkGetPrimaryClanDataStart(p1) end

---@return number
function NetworkGetPrimaryClanDataSuccess() end

---@return number
function NetworkGetPvcBalance() end

---@return number
function NetworkGetPvcTransferBalance() end

---@return number
function NetworkGetRandomInt() end

---@param rangeStart number
---@param rangeEnd number
---@return number
function NetworkGetRandomIntInRange(rangeStart, rangeEnd) end

---@param rangeStart number
---@param rangeEnd number
---@return number
function NetworkGetRandomIntRanged(rangeStart, rangeEnd) end

---@return number
function NetworkGetRemainingTransferBalance() end

---@return number
function NetworkGetRemainingVcDailyTransfers() end

---@return number
function NetworkGetRemainingVcDailyTransfers_2() end

---@param randomInt number
---@return vector3
---@return number
function NetworkGetRespawnResult(randomInt) end

---@param p0 number
---@return number
function NetworkGetRespawnResultFlags(p0) end

---@return boolean
function NetworkGetRosPrivilege_10() end

---@return boolean
function NetworkGetRosPrivilege_24() end

---@return boolean
function NetworkGetRosPrivilege_25() end

---@return boolean
function NetworkGetRosPrivilege_3() end

---@return boolean
function NetworkGetRosPrivilege_4() end

---@return boolean
function NetworkGetRosPrivilege_9() end

---@return number
function NetworkGetScriptStatus() end

---@return number
---@return number
---@return number
function NetworkGetServerTime() end

---@return string
function NetworkGetStringBankBalance() end

---@return string
function NetworkGetStringBankWalletBalance() end

---@param characterSlot number
---@return string
function NetworkGetStringWalletBalance(characterSlot) end

---@return number
function NetworkGetTalkerProximity() end

---@return number
function NetworkGetTargetingMode() end

---@return boolean
function NetworkGetThisScriptIsNetworkScript() end

---@return number
function NetworkGetTimeoutTime() end

---@return number
function NetworkGetTotalNumPlayers() end

---@param networkHandle number
---@return boolean
---@return number
function NetworkGetTransitionHost(networkHandle) end

---@param dataCount number
---@return number
---@return number
function NetworkGetTransitionMembers(dataCount) end

---@return number
function NetworkGetTunableCloudCrc() end

---@return number
function NetworkGetTunablesVersion() end

---@param player Player
---@return number
function NetworkGetUnreliableResendCountForPlayer(player) end

---@return number
function NetworkGetVcBalance() end

---@return number
function NetworkGetVcBankBalance() end

---@param amount number
---@return boolean
function NetworkGetVcBankBalanceIsNotLessThan(amount) end

---@param amount number
---@param characterSlot number
---@return boolean
function NetworkGetVcBankWalletBalanceIsNotLessThan(amount, characterSlot) end

---@param characterSlot number
---@return number
function NetworkGetVcWalletBalance(characterSlot) end

---@param amount number
---@param characterSlot number
---@return boolean
function NetworkGetVcWalletBalanceIsNotLessThan(amount, characterSlot) end

---@param playerSrc string
---@return vector3
function NetworkGetVoiceProximityOverrideForPlayer(playerSrc) end

---@param amount number
---@param networkHandle? number
---@return number
function NetworkGivePlayerJobshareCash(amount, networkHandle) end

---@param friendIndex number
---@param bufferSize number
---@return number
function NetworkHandleFromFriend(friendIndex, bufferSize) end

---@param memberId string
---@param bufferSize number
---@return number
function NetworkHandleFromMemberId(memberId, bufferSize) end

---@param player Player
---@param bufferSize number
---@return number
function NetworkHandleFromPlayer(player, bufferSize) end

---@param userId string
---@param bufferSize number
---@return number
function NetworkHandleFromUserId(userId, bufferSize) end

---@return boolean
function NetworkHasAgeRestrictedProfile() end

---@param player Player
---@return boolean
function NetworkHasCachedPlayerHeadBlendData(player) end

---@param doorHash string|Hash
---@return boolean
function NetworkHasControlOfDoor(doorHash) end

---@param entity Entity
---@return boolean
function NetworkHasControlOfEntity(entity) end

---@param netId number
---@return boolean
function NetworkHasControlOfNetworkId(netId) end

---@param doorHash string|Hash
---@return boolean
function NetworkHasControlOfPavementStats(doorHash) end

---@param pickup Pickup
---@return boolean
function NetworkHasControlOfPickup(pickup) end

---@param entity Entity
---@return boolean
function NetworkHasEntityBeenRegisteredWithThisThread(entity) end

---@return boolean
function NetworkHasFollowInvite() end

---@return boolean
function NetworkHasGameBeenAltered() end

---@return boolean
function NetworkHasHeadset() end

---@param networkHandle number
---@return boolean
---@return number
function NetworkHasInviteBeenAcked(networkHandle) end

---@param p0 number
---@return boolean
---@return number
function NetworkHasInvitedGamer(p0) end

---@param p0 number
---@return boolean
---@return number
function NetworkHasInvitedGamerToTransition(p0) end

---@return boolean
function NetworkHasPendingInvite() end

---@return boolean
function NetworkHasPlayerBeenBanned() end

---@param player Player
---@return boolean
function NetworkHasPlayerStartedTransition(player) end

---@return boolean
function NetworkHasReceivedHostBroadcastData() end

---@param index number
---@return boolean
function NetworkHasRosPrivilege(index) end

---@param privilege number
---@return boolean
---@return number
---@return vector3
function NetworkHasRosPrivilegeEndDate(privilege) end

---@return boolean
function NetworkHasSocialClubAccount() end

---@return boolean
function NetworkHasSocialNetworkingSharingPriv() end

---@param networkHandle number
---@return boolean
---@return number
function NetworkHasTransitionInviteBeenAcked(networkHandle) end

---@return boolean
function NetworkHasValidRosCredentials() end

---@param networkHandle number
---@return boolean
---@return number
function NetworkHasViewGamerUserContentResult(networkHandle) end

---@param networkHandle number
---@return number
---@return number
function NetworkHashFromGamerHandle(networkHandle) end

---@param player Player
---@return number
function NetworkHashFromPlayerHandle(player) end

---@param p0 number
---@param player Player
---@return boolean
function NetworkHaveCommunicationPrivileges(p0, player) end

---@return boolean
function NetworkHaveJustUploadLater() end

---@return boolean
function NetworkHaveOnlinePrivilege_2() end

---@return boolean
function NetworkHaveOnlinePrivileges() end

---@return boolean
function NetworkHaveRosBannedPriv() end

---@return boolean
function NetworkHaveRosCreateTicketPriv() end

---@return boolean
function NetworkHaveRosLeaderboardWritePriv() end

---@return boolean
function NetworkHaveRosMultiplayerPriv() end

---@return boolean
function NetworkHaveRosSocialClubPriv() end

---@return boolean
function NetworkHaveSocialClubPrivilege() end

---@param p0 number
---@return boolean
function NetworkHaveUserContentPrivileges(p0) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 boolean
---@param p6 boolean
---@param p7 number
---@param p8 number
---@param p9 number
---@return boolean
function NetworkHostTransition(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9) end

---@param wallet number
---@param bank number
function NetworkInitializeCash(wallet, bank) end

---@param p1 number
---@return boolean
---@return number
---@return number
---@return number
function NetworkInviteGamers(p1) end

---@param p1 number
---@return boolean
---@return number
function NetworkInviteGamersToTransition(p1) end

---@return boolean
function NetworkIsActivitySession() end
