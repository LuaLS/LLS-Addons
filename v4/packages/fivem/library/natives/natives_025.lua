---@meta

---@param p0 number
---@return boolean
function IsWaypointPlaybackGoingOnForPed(p0) end

---@param vehicle Vehicle
---@return boolean
function IsWaypointPlaybackGoingOnForVehicle(vehicle) end

---@param weaponHash string|Hash
---@return boolean
function IsWeaponValid(weaponHash) end

---@return boolean
function IsWorldPointWithinBrainActivationRange() end

---@return boolean
function IsXbox360Version() end

---@param vehicle Vehicle
---@param toggle boolean
---@param depth1 number
---@param depth2 number
---@param depth3 number
function JitterVehicle(vehicle, toggle, depth1, depth2, depth3) end

---@param toggle boolean
---@param ped Ped
function KeyHudColour(toggle, ped) end

---@param ped Ped
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
---@param p4 boolean
function KnockOffPedProp(ped, p1, p2, p3, p4) end

---@param ped Ped
function KnockPedOffVehicle(ped) end

---@return boolean
function LandingMenuIsActive() end

---@return boolean
---@return number
---@return number
function Leaderboards2ReadByHandle() end

---@param gamerHandleCsv string
---@param platformName string
---@return boolean
---@return number
function Leaderboards2ReadByPlatform(gamerHandleCsv, platformName) end

---@param p1 number
---@return boolean
---@return number
---@return number
function Leaderboards2ReadByRadius(p1) end

---@param p1 number
---@param p2 number
---@return boolean
---@return number
function Leaderboards2ReadByRank(p1, p2) end

---@param p2 number
---@param p4 number
---@param p6 number
---@return boolean
---@return number
---@return number
---@return number
---@return number
function Leaderboards2ReadByRow(p2, p4, p6) end

---@param p1 number
---@param p2 number
---@return boolean
---@return number
function Leaderboards2ReadByScoreFloat(p1, p2) end

---@param p1 number
---@param p2 number
---@return boolean
---@return number
function Leaderboards2ReadByScoreInt(p1, p2) end

---@param p2 number
---@param p3 boolean
---@param p4 number
---@param p5 number
---@return boolean
---@return number
---@return number
function Leaderboards2ReadFriendsByRow(p2, p3, p4, p5) end

---@return boolean
---@return number
---@return number
---@return number
function Leaderboards2ReadRankPrediction() end

---@param p0 number
---@return boolean
---@return number
function Leaderboards2WriteData(p0) end

---@return boolean
---@return number
---@return number
function Leaderboards2WriteDataForEventType() end

---@param p0 number
---@return boolean
---@return number
function LeaderboardsCacheDataRow(p0) end

function LeaderboardsClearCacheData() end

---@param statName string|Hash
---@param value number
function LeaderboardsDeaths(statName, value) end

---@param p0 number
---@param p1 number
---@param p2? number
---@return boolean
---@return number
function LeaderboardsGetCacheDataRow(p0, p1, p2) end

---@param p0 number
---@return boolean
function LeaderboardsGetCacheExists(p0) end

---@param p0 number
---@return number
function LeaderboardsGetCacheNumberOfRows(p0) end

---@param p0 number
---@return number
function LeaderboardsGetCacheTime(p0) end

---@param p0 number
---@param p1 number
---@param p2 number
---@return number
function LeaderboardsGetColumnId(p0, p1, p2) end

---@param p0 number
---@param p1 number
---@param p2 number
---@return number
function LeaderboardsGetColumnType(p0, p1, p2) end

---@param p0 number
---@param p1 number
---@return number
function LeaderboardsGetNumberOfColumns(p0, p1) end

---@return boolean
function LeaderboardsReadAnyPending() end

---@param p0 number
---@param p1 number
---@param p2 number
---@return number
function LeaderboardsReadClear(p0, p1, p2) end

---@return number
function LeaderboardsReadClearAll() end

---@param p0 number
---@param p1 number
---@param p2 number
---@return boolean
function LeaderboardsReadPending(p0, p1, p2) end

---@param p0 number
---@param p1 number
---@param p2 number
---@return boolean
function LeaderboardsReadSuccessful(p0, p1, p2) end

---@param p0 number
---@param p1 number
---@param p2 number
function LeaderboardsWriteAddColumn(p0, p1, p2) end

---@param p0 number
---@param p1 number
---@param p2 number
function LeaderboardsWriteAddColumnLong(p0, p1, p2) end

function LeaveCursorMode() end

---@param modelHash string|Hash
function LinkNamedRendertarget(modelHash) end

---@param emitterName string
---@param entity Entity
function LinkStaticEmitterToEntity(emitterName, entity) end

function LoadAllObjectsNow() end

---@param keepInMemory boolean
---@return boolean
function LoadAllPathNodes(keepInMemory) end

---@param name string
---@param transitionTime number
function LoadCloudHat(name, transitionTime) end

---@param hash string|Hash
function LoadContentChangeSetGroup(hash) end

---@param waterType number
function LoadGlobalWaterType(waterType) end

---@param interior number
function LoadInterior(interior) end

function LoadMissionCreatorData() end

---@param p0 string
---@param p3 boolean
---@return boolean
---@return number
---@return number
function LoadMissionCreatorPhoto(p0, p3) end

---@param movieMeshSetName string
---@return number
function LoadMovieMeshSet(movieMeshSetName) end

function LoadMpDlcMaps() end

---@param playerSrc string
function LoadPlayerCommerceData(playerSrc) end

---@param playerSrc string
function LoadPlayerCommerceDataExt(playerSrc) end

---@param resourceName string
---@param fileName string
---@return string
function LoadResourceFile(resourceName, fileName) end

---@param ropeId number
---@param rope_preset string
function LoadRopeData(ropeId, rope_preset) end

---@param x number
---@param y number
---@param z number
function LoadScene(x, y, z) end

function LoadSpDlcMaps() end

---@param streamName string
---@param soundSet string
---@return boolean
function LoadStream(streamName, soundSet) end

---@param streamName string
---@param startOffset number
---@param soundSet string
---@return boolean
function LoadStreamWithStartOffset(streamName, startOffset, soundSet) end

---@param videoCliphash string|Hash
---@return boolean
function LoadTvChannel(videoCliphash) end

---@param tvChannel number
---@param playlistName string
---@param restart boolean
function LoadTvChannelSequence(tvChannel, playlistName, restart) end

---@param filename string
---@return boolean
function LoadUgcFile(filename) end

---@param resourceName string
---@param fileName string
---@return boolean
function LoadWaterFromPath(resourceName, fileName) end

---@return boolean
function LoadingscreenGetLoadFreemode() end

---@return boolean
function LoadingscreenGetLoadFreemodeWithEventName() end

---@return boolean
function LoadingscreenIsLoadingFreemode() end

---@param toggle boolean
function LoadingscreenSetIsLoadingFreemode(toggle) end

---@param toggle boolean
function LoadingscreenSetLoadFreemode(toggle) end

---@param toggle boolean
function LoadingscreenSetLoadFreemodeWithEventName(toggle) end

---@return number
function LocalizationGetSystemDateFormat() end

---@return number
function LocalizationGetSystemLanguage() end

function LockLoadingScreenButtons() end

---@param angle number
function LockMinimapAngle(angle) end

---@param x number
---@param y number
function LockMinimapPosition(x, y) end

---@param radioStationName string
---@param toggle boolean
function LockRadioStation(radioStationName, toggle) end

---@param radioStation string
---@param trackListName string
function LockRadioStationTrackList(radioStation, trackListName) end

---@param value number
---@return number
function Log10(value) end

---@param p0 string
function LogDebugInfo(p0) end

---@param vehicle Vehicle
---@param instantlyLower boolean
function LowerConvertibleRoof(vehicle, instantlyLower) end

---@param toggle number
function LowerMapPropDensity(toggle) end

---@param vehicle Vehicle
function LowerRetractableWheels(vehicle) end

---@param ped Ped
---@return boolean
function MakePedReload(ped) end

---@param object Object
function MarkObjectForDeletion(object) end

---@return number
function MaxRadioStationIndex() end

---@param vehicle Vehicle
---@param percentChange number
function ModifyVehicleTopSpeed(vehicle, percentChange) end

---@param x number
---@param y number
---@param height number
---@param radius number
function ModifyWater(x, y, height, radius) end

---@param direction number
function MoveFinger(direction) end

---@param p0 number
---@param p1 number
function MoveVehicleDecals(p0, p1) end

---@param channel number
function MumbleAddVoiceChannelListen(channel) end

---@param targetId number
---@param channel number
function MumbleAddVoiceTargetChannel(targetId, channel) end

---@param targetId number
---@param player Player
function MumbleAddVoiceTargetPlayer(targetId, player) end

---@param targetId number
---@param serverId number
function MumbleAddVoiceTargetPlayerByServerId(targetId, serverId) end

function MumbleClearVoiceChannel() end

---@param targetId number
function MumbleClearVoiceTarget(targetId) end

---@param targetId number
function MumbleClearVoiceTargetChannels(targetId) end

---@param targetId number
function MumbleClearVoiceTargetPlayers(targetId) end

---@param id number
function MumbleCreateChannel(id) end

---@param channel number
---@return boolean
function MumbleDoesChannelExist(channel) end

---@return number
function MumbleGetTalkerProximity() end

---@param serverId number
---@return number
function MumbleGetVoiceChannelFromServerId(serverId) end

---@return boolean
function MumbleIsActive() end

---@return boolean
function MumbleIsConnected() end

---@param playerSrc number
---@return boolean
function MumbleIsPlayerMuted(playerSrc) end

---@param player Player
---@return boolean
function MumbleIsPlayerTalking(player) end

---@param channel number
function MumbleRemoveVoiceChannelListen(channel) end

---@param targetId number
---@param channel number
function MumbleRemoveVoiceTargetChannel(targetId, channel) end

---@param targetId number
---@param player Player
function MumbleRemoveVoiceTargetPlayer(targetId, player) end

---@param targetId number
---@param serverId number
function MumbleRemoveVoiceTargetPlayerByServerId(targetId, serverId) end

---@param state boolean
function MumbleSetActive(state) end

---@param distance number
function MumbleSetAudioInputDistance(distance) end

---@param intentHash string|Hash
function MumbleSetAudioInputIntent(intentHash) end

---@param distance number
function MumbleSetAudioOutputDistance(distance) end

---@param playerSrc number
---@param toggle boolean
function MumbleSetPlayerMuted(playerSrc, toggle) end

---@param address string
---@param port number
function MumbleSetServerAddress(address, port) end

---@param serverId number
---@param submixId number
function MumbleSetSubmixForServerId(serverId, submixId) end

---@param value number
function MumbleSetTalkerProximity(value) end

---@param channel number
function MumbleSetVoiceChannel(channel) end

---@param targetId number
function MumbleSetVoiceTarget(targetId) end

---@param player Player
---@param volume number
function MumbleSetVolumeOverride(player, volume) end

---@param serverId number
---@param volume number
function MumbleSetVolumeOverrideByServerId(serverId, volume) end

function N_0x0032a6dba562c518() end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function N_0x0035bb914316f1e3(p0, p1, p2, p3) end

---@param blip Blip
---@return number
function N_0x003e92ba477f9d7f(blip) end

---@param p0 number
function N_0x006e4b040ed37ec3(p0) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function N_0x0077f15613d36993(p0, p1, p2, p3) end

---@param vehicle Vehicle
---@param modType number
---@param modIndex number
---@return boolean
function N_0x00834eac4a96e010(vehicle, modType, modIndex) end

---@param vehicleClass number
---@return number
function N_0x00c09f246abedd82(vehicleClass) end

---@param p0 number
---@return boolean
function N_0x01095c95cd46b624(p0) end
