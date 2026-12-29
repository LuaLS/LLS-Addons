---@meta

---@class CRecipientFilter
local RecipientFilterMeta = {}

function RecipientFilterMeta:AddAllPlayers() end

---@param position Vector
function RecipientFilterMeta:AddPAS(position) end

---@param position Vector
function RecipientFilterMeta:AddPVS(position) end

---@param player Player
function RecipientFilterMeta:AddPlayer(player) end

---@param players Player[]
function RecipientFilterMeta:AddPlayers(players) end

---@param team number
function RecipientFilterMeta:AddTeam(team) end

---@return number
function RecipientFilterMeta:GetCount() end

---@return Player[]
function RecipientFilterMeta:GetPlayers() end

function RecipientFilterMeta:RemoveAllPlayers() end

---@param players Player[]
function RecipientFilterMeta:RemoveMismatchedPlayers(players) end

---@param position Vector
function RecipientFilterMeta:RemovePAS(position) end

---@param position Vector
function RecipientFilterMeta:RemovePVS(position) end

---@param player Player
function RecipientFilterMeta:RemovePlayer(player) end

---@param players Player[]
function RecipientFilterMeta:RemovePlayers(players) end

---@param team number
function RecipientFilterMeta:RemoveTeam(team) end

---@param unreliable? boolean
---@return CRecipientFilter
function RecipientFilter(unreliable) end

---@param name string
---@param position Vector
---@param entity number
---@param channel? number
---@param volume? number
---@param level? number
---@param flags? number
---@param pitch? number
---@param dsp? number
---@param filter? CRecipientFilter
function EmitSound(name, position, entity, channel, volume, level, flags, pitch, dsp, filter) end

---@param name string
---@return number
function SoundDuration(name) end

---@alias GModNetReceiver fun(length: number, player: Player?)

net = {}

---@type table<string, GModNetReceiver>
net.Receivers = {}

---@type table<number, fun(typeId: number, value: any)>
net.WriteVars = {}

---@type table<number, fun(): any>
net.ReadVars = {}

function net.Abort() end

function net.Broadcast() end

---@return number,number
function net.BytesLeft() end

---@return number,number
function net.BytesWritten() end

---@param length number
---@param client? Player
function net.Incoming(length, client) end

---@return number
function net.ReadBit() end

---@return number
function net.ReadHeader() end

---@param length number
---@return string
function net.ReadData(length) end

---@param bits number
---@return number
function net.ReadInt(bits) end

---@param sequential? boolean
---@return table
function net.ReadTable(sequential) end

---@param typeID? number
---@return any
function net.ReadType(typeID) end

---@param bits number
---@return number
function net.ReadUInt(bits) end

---@param alpha? boolean
---@return Color
function net.ReadColor(alpha) end

---@param name string
---@param callback GModNetReceiver
function net.Receive(name, callback) end

---@param recipients Player|Player[]|CRecipientFilter
function net.Send(recipients) end

---@param players Player|Player[]
function net.SendOmit(players) end

---@param position Vector
function net.SendPAS(position) end

---@param position Vector
function net.SendPVS(position) end

function net.SendToServer() end

---@param name string
---@param unreliable? boolean
---@return boolean
function net.Start(name, unreliable) end

---@param value boolean|number
function net.WriteBit(value) end

---@param value Color
---@param alpha? boolean
function net.WriteColor(value, alpha) end

---@param data string
---@param length number
function net.WriteData(data, length) end

---@param value number
---@param bits number
function net.WriteInt(value, bits) end

---@param value table
---@param sequential? boolean
function net.WriteTable(value, sequential) end

---@param value any
function net.WriteType(value) end

---@param value number
---@param bits number
function net.WriteUInt(value, bits) end

---@return Angle
function net.ReadAngle() end

---@param value Angle
function net.WriteAngle(value) end

---@return boolean
function net.ReadBool() end

---@param value boolean|number
function net.WriteBool(value) end

---@return number
function net.ReadDouble() end

---@param value number
function net.WriteDouble(value) end

---@return Entity
function net.ReadEntity() end

---@param value Entity|nil
function net.WriteEntity(value) end

---@return number
function net.ReadFloat() end

---@param value number
function net.WriteFloat(value) end

---@return VMatrix
function net.ReadMatrix() end

---@param value VMatrix
function net.WriteMatrix(value) end

---@return Vector
function net.ReadNormal() end

---@param value Vector
function net.WriteNormal(value) end

---@return Player
function net.ReadPlayer() end

---@param value Player|nil
function net.WritePlayer(value) end

---@return string
function net.ReadString() end

---@param value string
function net.WriteString(value) end

---@return Vector
function net.ReadVector() end

---@param value Vector
function net.WriteVector(value) end

---@param name string
---@param target Player|CRecipientFilter|nil
---@param ... string|Entity|number|Vector|Angle|boolean
function SendUserMessage(name, target, ...) end

usermessage = {}

---@param name string
---@param callback fun(data: bf_read, ...: any)
---@param ... any
function usermessage.Hook(name, callback, ...) end

---@param name string
---@param message bf_read
function usermessage.IncomingMessage(name, message) end

---@return table
function usermessage.GetTable() end

umsg = {}

---@param name string
---@param target? Player|CRecipientFilter
function umsg.Start(name, target) end

function umsg.End() end

---@param angle Angle
function umsg.Angle(angle) end

---@param value boolean
function umsg.Bool(value) end

---@param value number
function umsg.Char(value) end

---@param entity Entity
function umsg.Entity(entity) end

---@param value number
function umsg.Float(value) end

---@param value number
function umsg.Long(value) end

---@param value number
function umsg.Short(value) end

---@param value string
function umsg.String(value) end

---@param value Vector
function umsg.Vector(value) end

---@param value Vector
function umsg.VectorNormal(value) end

---@class bf_read
local Message = {}

---@return Angle
function Message:ReadAngle() end

---@return boolean
function Message:ReadBool() end

---@return number
function Message:ReadChar() end

---@return Entity
function Message:ReadEntity() end

---@return number
function Message:ReadFloat() end

---@return number
function Message:ReadLong() end

---@return number
function Message:ReadShort() end

---@return string
function Message:ReadString() end

---@return Vector
function Message:ReadVector() end

---@return Vector
function Message:ReadVectorNormal() end

function Message:Reset() end
