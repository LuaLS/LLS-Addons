---@meta

---@alias ENetPacketFlag 'reliable'|'unreliable'|'unsequenced'
---@alias ENetEventType 'connect'|'disconnect'|'receive'
---@alias ENetPeerState 'disconnected'|'connecting'|'acknowledging_connect'|'connection_pending'|'connection_succeeded'|'connected'|'disconnect_later'|'disconnecting'|'acknowledging_disconnect'|'zombie'|'unknown'

---@class ENetEvent
---@field type ENetEventType
---@field peer ENetPeer
---@field data string|integer
---@field channel? integer

---@class ENetPeer
local Peer = {}

---@param data? integer
function Peer:disconnect(data) end

---@param data? integer
function Peer:disconnect_now(data) end

---@param data? integer
function Peer:disconnect_later(data) end

function Peer:reset() end

function Peer:ping() end

---@param channel? integer
---@return ...([string,integer]|[nil,nil])
function Peer:receive(channel) end

---@param data string
---@param channel? integer
---@param flag? ENetPacketFlag
function Peer:send(data, channel, flag) end

---@param interval integer
---@param acceleration integer
---@param deceleration integer
function Peer:throttle_configure(interval, acceleration, deceleration) end

---@param interval? integer
---@return integer
function Peer:ping_interval(interval) end

---@param limit? number
---@param minimum? number
---@param maximum? number
---@return number,number,number
function Peer:timeout(limit, minimum, maximum) end

---@return integer
function Peer:index() end

---@return ENetPeerState
function Peer:state() end

---@return integer
function Peer:connect_id() end

---@param value? number
---@return number
function Peer:round_trip_time(value) end

---@param value? number
---@return number
function Peer:last_round_trip_time(value) end

---@class ENetHost
local Host = {}

---@param timeout? integer
---@return ENetEvent?
function Host:service(timeout) end

---@return ENetEvent?
function Host:check_events() end

---@return boolean
function Host:compress_with_range_coder() end

---@param address string
---@param channelCount? integer
---@param data? integer
---@return ENetPeer
function Host:connect(address, channelCount, data) end

function Host:flush() end

---@param data string
---@param channel? integer
---@param flag? ENetPacketFlag
function Host:broadcast(data, channel, flag) end

---@param limit integer
function Host:channel_limit(limit) end

---@param incoming integer
---@param outgoing integer
function Host:bandwidth_limit(incoming, outgoing) end

---@return string
function Host:get_socket_address() end

function Host:destroy() end

---@return integer
function Host:total_sent_data() end

---@return integer
function Host:total_received_data() end

---@return integer
function Host:service_time() end

---@return integer
function Host:peer_count() end

---@param index integer
---@return ENetPeer
function Host:get_peer(index) end

local enet = {}

---@param address? string
---@param peers? integer
---@param channels? integer
---@param incoming? integer
---@param outgoing? integer
---@return ...([ENetHost]|[nil,string])
function enet.host_create(address, peers, channels, incoming, outgoing) end

---@return string
function enet.linked_version() end

return enet
